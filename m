From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vm: add a tiny Windows (Validation OS)
Date: Mon, 01 Jun 2026 09:55:45 +0000
Message-ID: <492435.rc3333220108@nixpkgs.nixlore.dev>
In-Reply-To: <492435.patch.dec2a956a320@nixpkgs.nixlore.dev>
References: <492435@nixpkgs.nixlore.dev> <492435.patch.dec2a956a320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492435#discussion_r3333220108
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/windows/default.nix b/pkgs/build-support/vm/windows/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +, customQemu ? null
> +}:
> +
> +rec {
> +  validationIso = fetchurl {
> +    url = "https://software-static.download.prss.microsoft.com/dbazure/998969d5-f34g-4e03-ac9d-1f9786c66749/26100.7019.251023-1855.ge_release_svc_prod3_amd64fre_en-us_VALIDATIONOS.iso";
> +    sha256 = "sha256-gHWQkjXi4ALAtB8q7F8b8hFoQ1lZThrFq9ivD3m/oGc=";
> +    meta.license = lib.licenses.unfree;

Sadly we have to keep this unfree. I am not too sure if we can still do this, but no response has been received so it means effectively a no as @JamieMagee said:
https://github.com/user-attachments/assets/ec1d0535-2cd0-4a72-a1b9-d93000018a82
