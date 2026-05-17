From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/blueman: define services in nix
Date: Sun, 17 May 2026 21:27:47 +0000
Message-ID: <517250.c4472566138@nixpkgs.nixlore.dev>
In-Reply-To: <517250@nixpkgs.nixlore.dev>
References: <517250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517250#issuecomment-4472566138
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is an issue: current implementation does not enable the user services, so they do not start with the graphical session. The only way right now (without relying on home-manager) is to enable them imperatively, which IMO defeats the purpose on nixOS.

This issue is invalid because the blueman package contains an XDG autostart file, which is the correct way to start the applet with the graphical session. This is also how blueman is intended to work officially.
