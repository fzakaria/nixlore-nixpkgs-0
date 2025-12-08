From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustPlatform.cargoAuditHook: init, run by default
Date: Mon, 08 Dec 2025 18:38:30 +0000
Message-ID: <458881.rc2599727464@nixpkgs.nixlore.dev>
In-Reply-To: <458881.patch.0208aab9b45d@nixpkgs.nixlore.dev>
References: <458881@nixpkgs.nixlore.dev> <458881.patch.0208aab9b45d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458881#discussion_r2599727464
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rust-advisory-db/package.nix b/pkgs/by-name/ru/rust-advisory-db/package.nix
> @@ -0,0 +1,19 @@
> [...]
> +
> +  owner = "rustsec";
> +  repo = "advisory-db";
> +  rev = "2ada48518d0e12b773af966e411d5e3418951825";
> +  hash = "sha256-/BHC9R/M4O2AK2iLXbkeX8koDhG1uR+3koIkOfiJEv0=";
> +
> +  meta = {
> +    description = "repository of security advisories filed against Rust crates";

```suggestion
    description = "Repository of security advisories filed against Rust crates";
```
Does this already automatically update?
