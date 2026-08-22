From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-scheduler-hook: init at 0.4.0
Date: Sat, 22 Aug 2026 16:09:33 +0000
Message-ID: <471136.rc3836437638@nixpkgs.nixlore.dev>
In-Reply-To: <471136.patch.477b964c2544@nixpkgs.nixlore.dev>
References: <471136@nixpkgs.nixlore.dev> <471136.patch.477b964c2544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471136#discussion_r3836437638
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openpbs/package.nix b/pkgs/by-name/op/openpbs/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +}:
> +let
> +  tclWithTk = symlinkJoin {
> +    name = "tcl-with-tk";
> +    paths = [
> +      tcl-8_5
> +      tk-8_5
> +      tk-8_5.dev

@lisanna-dettwyler any particular reason you used TCL 8.5 for this? I am trying to see if we can drop that version.
