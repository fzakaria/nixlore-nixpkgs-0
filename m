From: "Geobert" <Geobert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: input-remapper
Date: Sun, 12 Jul 2026 10:07:22 +0000
Message-ID: <540703.c4950787590@nixpkgs.nixlore.dev>
In-Reply-To: <540703@nixpkgs.nixlore.dev>
References: <540703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540703#issuecomment-4950787590
X-GitHub-Login: Geobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > How can I test that on my system?
>
> I copied the [derivation](https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/by-name/in/input-remapper/package.nix) to a local file, made the changes, and then built it with `:b callPackage path-to-file { }` from a `nix repl -f "<nixpkgs>"`

Thanks! And if I want to integrate it in my system? It’s blocking an update I want to do to install some fonts ^^'
