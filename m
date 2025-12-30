From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/uwsm: set default for waylandCompositors
Date: Tue, 30 Dec 2025 13:14:33 +0000
Message-ID: <474174.r3618212377@nixpkgs.nixlore.dev>
In-Reply-To: <474174@nixpkgs.nixlore.dev>
References: <474174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474174#pullrequestreview-3618212377
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I needed to add `environment.pathsToLink = [ "/share/wayland-sessions" ];` for uwsm to find the packaged hyprland.desktop.
