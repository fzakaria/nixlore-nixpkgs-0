From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/README: explain better why to use a `passthru.updateScript`
Date: Thu, 30 Jul 2026 20:06:48 +0000
Message-ID: <545903.rc3685903568@nixpkgs.nixlore.dev>
In-Reply-To: <545903.patch.9ac8839b3b44@nixpkgs.nixlore.dev>
References: <545903@nixpkgs.nixlore.dev> <545903.patch.9ac8839b3b44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545903#discussion_r3685903568
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -1052,10 +1048,65 @@ Furthermore each update script will be passed the following environment variable
> [...]
>  > [!Note]
>  > An update script will be usually run from the root of the Nixpkgs repository, but you should not rely on that.
> -> Also note that `update.nix` executes update scripts in parallel by default, so you should avoid running `git commit` or any other commands that cannot handle that.
> +> Also note that `update.nix` executes update scripts in parallel by default, so you should avoid running `git commit` or any other commands that cannot handle that, unless the `commit` feature is set for your `updateScript` (see [update-script-supported-features][supported-features]).
>  
>  While update scripts should not create commits themselves, `update.nix` supports automatically creating commits when running it with `--arg commit true`.
> -If you need to customize commit message, you can have the update script implement the `commit` feature.
> +If you need to customize commit message, you can have the update script implement the `commit` feature, as described in [update-script-supported-features][supported-features].

I know `[supported-features]` has already been used in the doc before this PR.  However, The rendered doc, at least by GitHub, does not know that link.  I suggest not adding more usages of it or fixing it in a following commit/PR.

https://github.com/user-attachments/assets/1dd5652a-d771-4ff9-b8eb-f78b3e629312
