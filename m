From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/README: explain better why to use a `passthru.updateScript`
Date: Sun, 02 Aug 2026 15:08:16 +0000
Message-ID: <545903.rc3699460832@nixpkgs.nixlore.dev>
In-Reply-To: <545903.rc3685937855@nixpkgs.nixlore.dev>
References: <545903@nixpkgs.nixlore.dev> <545903.rc3685937855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545903#discussion_r3699460832
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -1052,10 +1048,65 @@ Furthermore each update script will be passed the following environment variable
> [...]
> +```nix
> +nix-update-script {
> +  extraArgs = [
> +    "--version-regex"
> +    "release-(.*)"
> +  ];
> +}
> +```

> > These functions are described below.
> 
> I am not quite sure what you want to describe here according to your `nix-update-script` section.

I don't understand why, I wrote that I describe Nix functions that can be used as `passthru.updateScript`s. Maybe you could narrow down the diff hunk that you don't understand?

> My guess is to describe expected input of the updater. But you did not describe that for `nix-update-script`.

Why not? Didn't I describe `extraArgs`? Why is actually the only argument supported by this `nix-update-script` Nix function?

I did make a few small modifications to this section.
