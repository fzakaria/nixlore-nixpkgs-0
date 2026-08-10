From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fdroidserver: 2.4.3 -> 2.4.5-unstable-2026-06-11, python3Packages.androguard: 4.1.3 -> 4.1.4, gradlew-fdroid: init at 0.0.1-unstable-2026-06-06
Date: Mon, 10 Aug 2026 19:31:50 +0000
Message-ID: <541022.rc3752725268@nixpkgs.nixlore.dev>
In-Reply-To: <541022.patch.d0b67c833074@nixpkgs.nixlore.dev>
References: <541022@nixpkgs.nixlore.dev> <541022.patch.d0b67c833074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541022#discussion_r3752725268
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gradlew-fdroid/package.nix b/pkgs/by-name/gr/gradlew-fdroid/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  fetchFromGitLab,
> +  python3Packages,
> +  writableTmpDirAsHomeHook,
> +}:
> +
> +python3Packages.buildPythonApplication (finalAttrs: {
> +  pname = "gradlew-fdroid";
> +  version = "0.0.1-unstable-2026-06-06";

```suggestion
  version = "0-unstable-2026-06-06";
```
there are no releases IIRC
