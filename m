From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] check-meta: init packageType
Date: Tue, 18 Nov 2025 20:02:04 +0000
Message-ID: <459543.rc2539538388@nixpkgs.nixlore.dev>
In-Reply-To: <459543.patch.bb6ef1f994f2@nixpkgs.nixlore.dev>
References: <459543@nixpkgs.nixlore.dev> <459543.patch.bb6ef1f994f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459543#discussion_r2539538388
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -249,6 +249,53 @@ Code to be executed on a peripheral device or embedded controller, built by a th
>  
>  Code to run on a VM interpreter or JIT compiled into bytecode by a third party. This includes packages which download Java `.jar` files from another source.
>  
> +## Types {#sec-meta-type}
> +
> +As derivations are synonymous with packages in nixpkgs, it is difficult to determine what kind of package a derivation is. To solve this, the `type` attribute exists.
> +These types are based on the [component type](https://cyclonedx.org/docs/1.7/json/#components_items_type) in the [CycloneDX SBOM](https://cyclonedx.org) &
> +[`SoftwarePurpose`](https://spdx.github.io/spdx-spec/v3.0.1/model/Software/Vocabularies/SoftwarePurpose/) voab in the [SPDX SBOM](https://spdx.dev/) formats.

```suggestion
[`SoftwarePurpose`](https://spdx.github.io/spdx-spec/v3.0.1/model/Software/Vocabularies/SoftwarePurpose/) vocab in the [SPDX SBOM](https://spdx.dev/) formats.
```

but actually, and for other usage thereof, it should be ***vocabulary***. We can spare the added bytes and use proper english.
