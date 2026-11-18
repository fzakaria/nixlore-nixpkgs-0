From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add ngi team to pycalendar packages
Date: Wed, 18 Nov 2026 10:11:11 +0000
Message-ID: <589544.rc4612192512@nixpkgs.nixlore.dev>
In-Reply-To: <589544.patch.10a764b0fd1d@nixpkgs.nixlore.dev>
References: <589544@nixpkgs.nixlore.dev> <589544.patch.10a764b0fd1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589544#discussion_r4612192512
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calendar-cli/package.nix b/pkgs/by-name/ca/calendar-cli/package.nix
> @@ -69,11 +69,12 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>    };
>  
>    meta = {
> -    changelog = "https://github.com/pycalendar/calendar-cli/releases/tag/${finalAttrs.src.tag}";
>      description = "Simple command-line CalDav client";
>      homepage = "https://github.com/pycalendar/calendar-cli";
> +    changelog = "https://github.com/pycalendar/calendar-cli/releases/tag/${finalAttrs.src.tag}";

Why???
