From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add ngi team to pycalendar packages
Date: Wed, 18 Nov 2026 18:02:48 +0000
Message-ID: <589544.rc4618582381@nixpkgs.nixlore.dev>
In-Reply-To: <589544.patch.6bcd9bffa2de@nixpkgs.nixlore.dev>
References: <589544@nixpkgs.nixlore.dev> <589544.patch.6bcd9bffa2de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589544#discussion_r4618582381
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/calendaring-config/default.nix b/pkgs/development/python-modules/calendaring-config/default.nix
> @@ -42,7 +42,7 @@ buildPythonPackage (finalAttrs: {
>    ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
>  
>    meta = {
> -    changelog = "https://github.com/PyCalendar/calendaring-config/blob/${finalAttrs.src.tag}/docs/changelog.rst";
> +    changelog = "https://github.com/PyCalendar/calendaring-config/blob/${finalAttrs.src.rev}/docs/changelog.rst";

```suggestion
    changelog = "https://github.com/PyCalendar/calendaring-config/blob/${finalAttrs.src.tag}/docs/changelog.rst";
```
