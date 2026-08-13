From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {hister,nixos/hister,nixosTests.hister}: init at 0.17.0
Date: Thu, 13 Aug 2026 07:25:09 +0000
Message-ID: <512162.rc3773271236@nixpkgs.nixlore.dev>
In-Reply-To: <512162.patch.f5087b90fbe2@nixpkgs.nixlore.dev>
References: <512162@nixpkgs.nixlore.dev> <512162.patch.f5087b90fbe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512162#discussion_r3773271236
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hister/package.nix b/pkgs/by-name/hi/hister/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  strictDeps = true;
> +
> +  vendorHash = "sha256-ozTULKnUrzBy+tK/eSq7exPVjXp43mSzg4EOWG+r1No=";
> +  proxyVendor = true;
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    makeWrapper

A binary wrapper is enough in this case, see https://nixos.org/manual/nixpkgs/stable/#fun-makeWrapper

```suggestion
    makeBinaryWrapper
```
