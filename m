From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/uwsm: set default for waylandCompositors
Date: Wed, 07 Jan 2026 04:15:29 +0000
Message-ID: <474174.c3717253357@nixpkgs.nixlore.dev>
In-Reply-To: <474174@nixpkgs.nixlore.dev>
References: <474174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474174#issuecomment-3717253357
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> environment.pathsToLink = [ "/share/wayland-sessions" ];

We should not do this. This will link wayland-sessions directory for all packages, even for those that we don't want (and is not in display manager.sessionPackages).
