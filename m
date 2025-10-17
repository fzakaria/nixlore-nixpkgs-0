From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/komga: Fails to resolve DNS inside service
Date: Fri, 17 Oct 2025 03:31:36 +0000
Message-ID: <452799.c3413688645@nixpkgs.nixlore.dev>
In-Reply-To: <452799@nixpkgs.nixlore.dev>
References: <452799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452799#issuecomment-3413688645
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as far as systemd settings, ipv6 is explicitly allowed:
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/komga.nix#L152-L156

[RestrictAddressFamilies](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RestrictAddressFamilies)
