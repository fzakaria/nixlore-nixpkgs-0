From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/systemd-xdg-autostart: init
Date: Tue, 30 Jun 2026 20:13:01 +0000
Message-ID: <522341.c4847539863@nixpkgs.nixlore.dev>
In-Reply-To: <522341@nixpkgs.nixlore.dev>
References: <522341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522341#issuecomment-4847539863
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR updated: I removed the `has_autostart_unit` function because I couldn't find the `"app-...@autostart.target"` naming convention documented anywhere, so I'm not sure if we should be relying on it.

Also removed a lot of repeated code and simplified the code. It should now be clearer what the differences between tests are.
