From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] python3Packages.openai: 2.53.0 -> 3.14.1
Date: Thu, 08 Oct 2026 04:23:58 +0000
Message-ID: <564353.rc4214625341@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353#discussion_r4214625341
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/sploitscan/package.nix b/pkgs/by-name/sp/sploitscan/package.nix
> @@ -23,6 +24,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>    dependencies = with python3.pkgs; [
>      gitpython
>      google-genai
> +    httpx2

```suggestion
```
It's not in https://github.com/xaitax/SploitScan/blob/v.0.14.1/pyproject.toml#L12-L19.
