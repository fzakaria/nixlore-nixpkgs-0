From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelane: 3.0.0.dev50 -> 3.0.0.dev52
Date: Sat, 21 Feb 2026 22:30:32 +0000
Message-ID: <492220.rc2836746392@nixpkgs.nixlore.dev>
In-Reply-To: <492220.patch.af70247b62fb@nixpkgs.nixlore.dev>
References: <492220@nixpkgs.nixlore.dev> <492220.patch.af70247b62fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492220#discussion_r2836746392
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librelane/package.nix b/pkgs/by-name/li/librelane/package.nix
> @@ -38,6 +39,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
>  
>    nativeBuildInputs = [
>      makeWrapper
> +    python3Packages.pythonRelaxDepsHook

```suggestion
```
This should not be needed.
