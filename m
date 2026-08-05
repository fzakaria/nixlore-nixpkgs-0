From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wheelMetadataVersionPatchHook: init
Date: Wed, 05 Aug 2026 00:38:42 +0000
Message-ID: <549344.rc3717135345@nixpkgs.nixlore.dev>
In-Reply-To: <549344.patch.d7fe69502cb6@nixpkgs.nixlore.dev>
References: <549344@nixpkgs.nixlore.dev> <549344.patch.d7fe69502cb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549344#discussion_r3717135345
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/wheel-metadata-version-patch-hook.sh b/pkgs/development/interpreters/python/hooks/wheel-metadata-version-patch-hook.sh
> @@ -0,0 +1,60 @@
> [...]
> +    if grep -q "^Version:" "$metadata_file"; then
> +        sed -i -E "s/^(Version:).*/\1 $version/" "$metadata_file"
> +    else
> +        echo "Error: No patchable version specification found"
> +    fi
> +}
> +
> +pyprojectVersionPatchPhase() {

```suggestion
wheelMetadataVersionPatchPhase() {
```
