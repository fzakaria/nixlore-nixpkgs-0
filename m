From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelane: improve derivation and add updateScript
Date: Sat, 21 Feb 2026 22:47:24 +0000
Message-ID: <492208.rc2836769080@nixpkgs.nixlore.dev>
In-Reply-To: <492208.patch.5c816474d0c8@nixpkgs.nixlore.dev>
References: <492208@nixpkgs.nixlore.dev> <492208.patch.5c816474d0c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492208#discussion_r2836769080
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
This is included by default.
