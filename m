From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] changedetection-io: 0.53.6 -> 0.60.8
Date: Sun, 04 Oct 2026 08:38:53 +0000
Message-ID: <569349.rc4176789947@nixpkgs.nixlore.dev>
In-Reply-To: <569349.patch.60af6940bb59@nixpkgs.nixlore.dev>
References: <569349@nixpkgs.nixlore.dev> <569349.patch.60af6940bb59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569349#discussion_r4176789947
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/changedetection-io/package.nix b/pkgs/by-name/ch/changedetection-io/package.nix
> @@ -82,22 +107,41 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>  
>    meta = {
>      description = "Self-hosted free open source website change detection tracking, monitoring and notification service";
>      homepage = "https://github.com/dgtlmoon/changedetection.io";
> -    changelog = "https://github.com/dgtlmoon/changedetection.io/releases/tag/${src.tag}";
> -    license = lib.licenses.unfree;
> +    changelog = "https://github.com/dgtlmoon/changedetection.io/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.asl20;

License was changed to unfree kinda recently with #480089 by @dotlambda, I agree on that license change for packaging it here.

Why change it back to Apache 2.0, @DaVinci42?
