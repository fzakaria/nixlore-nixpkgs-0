From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: update changelogs (trivial cases)
Date: Wed, 29 Apr 2026 01:04:14 +0000
Message-ID: <514568.rc3158079504@nixpkgs.nixlore.dev>
In-Reply-To: <514568.r4193471878@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev> <514568.r4193471878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568#discussion_r3158079504
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/authlib/default.nix b/pkgs/development/python-modules/authlib/default.nix
> @@ -64,7 +64,7 @@ buildPythonPackage (finalAttrs: {
>    meta = {
>      description = "Library for building OAuth and OpenID Connect servers";
>      homepage = "https://github.com/lepture/authlib";
> -    changelog = "https://github.com/lepture/authlib/blob/${finalAttrs.src.tag}/docs/upgrades/changelog.rst";
> +    changelog = "https://github.com/lepture/authlib/blob/v1.6.9/docs/changelog.rst";

this doesn't seem right
