From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/README: explain better why to use a `passthru.updateScript`
Date: Sun, 02 Aug 2026 14:25:06 +0000
Message-ID: <545903.rc3699335328@nixpkgs.nixlore.dev>
In-Reply-To: <545903.rc3685870597@nixpkgs.nixlore.dev>
References: <545903@nixpkgs.nixlore.dev> <545903.rc3685870597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545903#discussion_r3699335328
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -1052,10 +1048,65 @@ Furthermore each update script will be passed the following environment variable
>  
>  > [!Note]
>  > An update script will be usually run from the root of the Nixpkgs repository, but you should not rely on that.
> -> Also note that `update.nix` executes update scripts in parallel by default, so you should avoid running `git commit` or any other commands that cannot handle that.
> +> Also note that `update.nix` executes update scripts in parallel by default, so you should avoid running `git commit` or any other commands that cannot handle that, unless the `commit` feature is set for your `updateScript` (see [update-script-supported-features][supported-features]).

> This diff is just wrong.

You are right!
