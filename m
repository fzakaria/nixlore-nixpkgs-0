From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-dawn: init at v20260624.223603
Date: Tue, 27 Jan 2026 06:37:12 +0000
Message-ID: <483788.rc2730478363@nixpkgs.nixlore.dev>
In-Reply-To: <483788.patch.f514998a002b@nixpkgs.nixlore.dev>
References: <483788@nixpkgs.nixlore.dev> <483788.patch.f514998a002b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483788#discussion_r2730478363
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-dawn/package.nix b/pkgs/by-name/go/google-dawn/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  name = "google-dawn";
> +  version = "v20260124.162112";
> +  src = fetchFromGitHub {
> +    owner = "google";
> +    repo = "dawn";
> +    rev = finalAttrs.version;
> +    hash = "sha256-dOYx58EsoPQm77FzHwSfMB4gORNQ1mv84coyAc4n1dM";
> +    fetchSubmodules = false;

```suggestion
    fetchSubmodules = true;
```
