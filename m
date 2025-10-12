From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: segfaulting
Date: Sun, 12 Oct 2025 02:33:14 +0000
Message-ID: <448456.c3393855065@nixpkgs.nixlore.dev>
In-Reply-To: <448456@nixpkgs.nixlore.dev>
References: <448456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448456#issuecomment-3393855065
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce, no.

I’m aware of the VFX Reference platform but it’s quite an effort to make that happen in Nixpkgs across all the relevant packages and their maintainers. (There’s also some argument that Nix solves some—but not all—of the issues it aims to fix.)

What window manager are you using? Do you have any QT env vars set when running Resolve?

---

It’s probably not relevant, but `channels(root): "nixos-23.05"` is generally a bit suspect.
