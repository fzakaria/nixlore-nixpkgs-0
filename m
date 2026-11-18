From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add ngi team to pycalendar packages
Date: Wed, 18 Nov 2026 18:03:54 +0000
Message-ID: <589544.rc4618595166@nixpkgs.nixlore.dev>
In-Reply-To: <589544.patch.865ca9fae1fe@nixpkgs.nixlore.dev>
References: <589544@nixpkgs.nixlore.dev> <589544.patch.865ca9fae1fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589544#discussion_r4618595166
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/x-wr-timezone/default.nix b/pkgs/development/python-modules/x-wr-timezone/default.nix
> @@ -48,10 +48,12 @@ buildPythonPackage rec {
>    pythonImportsCheck = [ "x_wr_timezone" ];
>  
>    meta = {
> -    changelog = "https://github.com/PyCalendar/x-wr-timezone/blob/${src.tag}/README.rst#changelog";
> +    changelog = "https://github.com/PyCalendar/x-wr-timezone/blob/${finalAttrs.src.rev}/README.rst#changelog";
>      description = "Convert calendars using X-WR-TIMEZONE to standard ones";
>      homepage = "https://github.com/PyCalendar/x-wr-timezone";
> +    mainProgram = "x-wr-timezone";

Please maintain the alphabetical order.
