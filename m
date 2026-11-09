From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.anthropic: 1.8.0 -> 2.3.0
Date: Mon, 09 Nov 2026 00:11:04 +0000
Message-ID: <575786.rc4508397358@nixpkgs.nixlore.dev>
In-Reply-To: <575786.rc4508368713@nixpkgs.nixlore.dev>
References: <575786@nixpkgs.nixlore.dev> <575786.rc4508368713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575786#discussion_r4508397358
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llm-anthropic/default.nix b/pkgs/development/python-modules/llm-anthropic/default.nix
> @@ -30,7 +30,7 @@ buildPythonPackage (finalAttrs: {
>    ];
>  
>    dependencies = [
> -    anthropic
> +    anthropic_1

`anthropic 2` has symbols that changed case, causing the dependencies check to break.

(I'd use an override for anthropic, but those are apparently forbidden.) 

What do you suggest?
