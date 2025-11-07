From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] check-meta: init packageType
Date: Fri, 07 Nov 2025 19:45:39 +0000
Message-ID: <459543.rc2505221130@nixpkgs.nixlore.dev>
In-Reply-To: <459543.rc2505173369@nixpkgs.nixlore.dev>
References: <459543@nixpkgs.nixlore.dev> <459543.rc2505173369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459543#discussion_r2505221130
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/package-types.nix b/lib/package-types.nix
> @@ -0,0 +1,12 @@
> [...]
> +  "library"
> +  "container"
> +  "operating-system"
> +  "device-driver"
> +  "firmware"
> +  "file"
> +  "data"
> +] lib.id

> If it needs to match a given list, it should be documented as such.

There's nixpkgs docs which were included

> Including the meta option description and documentation. After all, this affects the very semantics of the option.

I'm about to push a commit to add comments to `lib/package-types.nix`

> It probably also should be changed to something like `cycloneDXComponentType` then.

I don't think that's good because readability, but also I was basing it on the CycloneDX component type. I don't want to have things strictly for 1 SBOM type and I don't want attributes for specific SBOM types. I only based it on the CycloneDX component type because that's a common SBOM format, I've used it before, and the names make sense.
