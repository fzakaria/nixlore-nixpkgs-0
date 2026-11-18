From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add ngi team to pycalendar packages
Date: Wed, 18 Nov 2026 19:05:40 +0000
Message-ID: <589544.rc4619328373@nixpkgs.nixlore.dev>
In-Reply-To: <589544.rc4618595166@nixpkgs.nixlore.dev>
References: <589544@nixpkgs.nixlore.dev> <589544.rc4618595166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589544#discussion_r4619328373
X-GitHub-Login: eljamm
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

This said, the closes thing I found to a convention regarding order is in the [NixOS manual](https://nixos.org/manual/nixpkgs/stable/#sec-standard-meta-attributes). If alphabetical order should be maintained here, there should at least be a note so future contributors would be aware.
