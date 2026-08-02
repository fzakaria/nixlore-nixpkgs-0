From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/README: explain better why to use a `passthru.updateScript`
Date: Sun, 02 Aug 2026 15:09:47 +0000
Message-ID: <545903.rc3699465100@nixpkgs.nixlore.dev>
In-Reply-To: <545903.rc3685951877@nixpkgs.nixlore.dev>
References: <545903@nixpkgs.nixlore.dev> <545903.rc3685951877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545903#discussion_r3699465100
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -1052,10 +1048,65 @@ Furthermore each update script will be passed the following environment variable
> [...]
> +### General Purpose Update Scripts
> +
> +For most software distributed by Nixpkgs, you don't have to write a custom `passthru.updateScript`, and Nixpkgs provides a few Nix functions that can be used instead.
> +These functions are described below.
> +
> +#### `nix-update-script`
> +
> +The program [`nix-update`](https://github.com/Mic92/nix-update) is a Python utility that is capable of finding new versions from numerous sources and updating the Nix files accordingly.

> > utility that is capable of finding new versions from numerous sources and updating the Nix files accordingly
> 
> Hmm, I am afraid this line can be used to describe many updaters so it does not add much info.

But I'm talking about the `nix-update` CLI program, not the `nix-update-script` Nix function. I think this is a good way of opening this section - describe `nix-update` first as a bare CLI utility, and then describe the relation of it to the `nix-update-script` Nix function.
