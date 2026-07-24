From: "sophiebsw" <sophiebsw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSEnv: enable strictDeps
Date: Fri, 24 Jul 2026 02:35:00 +0000
Message-ID: <544967.rc3642586973@nixpkgs.nixlore.dev>
In-Reply-To: <544967.rc3641248433@nixpkgs.nixlore.dev>
References: <544967@nixpkgs.nixlore.dev> <544967.rc3641248433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544967#discussion_r3642586973
X-GitHub-Login: sophiebsw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -346,7 +347,7 @@ runCommandLocal name
>    (
>      nameAttrs
>      // {
> -      inherit nativeBuildInputs;
> +      inherit nativeBuildInputs strictDeps;
>  
>        __structuredAttrs = true;

i don't think it will. i was just being overly cautious
