From: "bernborgess" <bernborgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lutris-free
Date: Tue, 28 Apr 2026 22:20:30 +0000
Message-ID: <513245.c4339493947@nixpkgs.nixlore.dev>
In-Reply-To: <513245@nixpkgs.nixlore.dev>
References: <513245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513245#issuecomment-4339493947
X-GitHub-Login: bernborgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@koffydrop 
> You can also use the overlay approach like this:
> 
> {
>   nixpkgs.overlays = [
>     (_: prev: {

> Solution seen here: [#426717 (comment)](https://github.com/NixOS/nixpkgs/issues/426717#issuecomment-3120592896)

Sorry, is this ` nixpkgs.overlays ` in the `configuration.nix` file? I've never used it before.

Edit:  Yes, it is. https://nixos.wiki/wiki/Overlays#:~:text=In%20NixOS
