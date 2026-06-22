From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] canaille: 0.2.7 -> 0.3.6
Date: Mon, 22 Jun 2026 21:05:25 +0000
Message-ID: <534234.rc3455440028@nixpkgs.nixlore.dev>
In-Reply-To: <534234.patch.43dd76b14764@nixpkgs.nixlore.dev>
References: <534234@nixpkgs.nixlore.dev> <534234.patch.43dd76b14764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534234#discussion_r3455440028
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/canaille/package.nix b/pkgs/by-name/ca/canaille/package.nix
> @@ -13,30 +12,16 @@ let
>  in
>  python.pkgs.buildPythonApplication rec {

```suggestion
python.pkgs.buildPythonApplication (finalAttrs: {
```
