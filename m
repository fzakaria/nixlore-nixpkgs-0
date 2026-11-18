From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add ngi team to pycalendar packages
Date: Wed, 18 Nov 2026 18:03:02 +0000
Message-ID: <589544.rc4618585113@nixpkgs.nixlore.dev>
In-Reply-To: <589544.rc4613130924@nixpkgs.nixlore.dev>
References: <589544@nixpkgs.nixlore.dev> <589544.rc4613130924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589544#discussion_r4618585113
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/icalendar-compatibility/default.nix b/pkgs/development/python-modules/icalendar-compatibility/default.nix
> @@ -47,10 +47,11 @@ buildPythonPackage rec {
>    pythonImportsCheck = [ "icalendar_compatibility" ];
>  
>    meta = {
> +    description = "Icalendar event information";
>      homepage = "https://icalendar-compatibility.readthedocs.io/en/latest/";
> -    changelog = "https://icalendar-compatibility.readthedocs.io/en/latest/changes.html";
> +    changelog = "https://github.com/PyCalendar/icalendar_compatibility/blob/${finalAttrs.src.rev}/docs/changes.rst";

```suggestion
    changelog = "https://github.com/PyCalendar/icalendar_compatibility/blob/${finalAttrs.src.tag}/docs/changes.rst";
```
