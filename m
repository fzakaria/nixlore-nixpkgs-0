From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutmut: Enable structured attributes and strict dependencies
Date: Sat, 24 Oct 2026 21:29:55 +0000
Message-ID: <578438.rc4368584673@nixpkgs.nixlore.dev>
In-Reply-To: <578438.patch.44bc33d420a2@nixpkgs.nixlore.dev>
References: <578438@nixpkgs.nixlore.dev> <578438.patch.44bc33d420a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578438#discussion_r4368584673
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mutmut/package.nix b/pkgs/by-name/mu/mutmut/package.nix
> @@ -9,6 +9,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
>    version = "3.2.0";
>    pyproject = true;
>  
> +  strictDeps = true;

```suggestion
```
enabled by default for python
