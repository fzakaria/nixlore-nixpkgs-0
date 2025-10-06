From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.calligra: crashes on launch
Date: Mon, 06 Oct 2025 05:25:30 +0000
Message-ID: <445940.c3369972382@nixpkgs.nixlore.dev>
In-Reply-To: <445940@nixpkgs.nixlore.dev>
References: <445940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445940#issuecomment-3369972382
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still doesn't work, although it's a different issue. The initial GUI opens, but trying to open any given app (other than quit) gives an error:

```
~
❯ nix run github:Pandapip1/nixpkgs/patch-7#kdePackages.calligra
kf.kio.gui: Could not find an executable named: "calligrawords"
"calligrawords"

~ took 2s
❯ nix run github:Pandapip1/nixpkgs/patch-7#kdePackages.calligra
kf.kio.gui: Could not find an executable named: "calligrastage"
"calligrastage"

~
❯ nix run github:Pandapip1/nixpkgs/patch-7#kdePackages.calligra
kf.kio.gui: Could not find an executable named: "calligrasheets"
"calligrasheets"

~
❯ nix run github:Pandapip1/nixpkgs/patch-7#kdePackages.calligra
kf.kio.gui: Could not find an executable named: "karbon"
"karbon"

~ took 2s
❯ nix run github:Pandapip1/nixpkgs/patch-7#kdePackages.calligra
"Empty command provided"
```
