From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vespa-cli: init at 8.679.50
Date: Tue, 05 May 2026 23:02:07 +0000
Message-ID: <514932.rc3192053247@nixpkgs.nixlore.dev>
In-Reply-To: <514932.patch.af3f97a3d616@nixpkgs.nixlore.dev>
References: <514932@nixpkgs.nixlore.dev> <514932.patch.af3f97a3d616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514932#discussion_r3192053247
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vespa-cli/package.nix b/pkgs/by-name/ve/vespa-cli/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +  vendorHash = "sha256-qC/8pIhsVbt9uUyLDiAW18tCUWDw3Agvmcx/CIUsCKQ=";
> +
> +  env.CGO_ENABLED = 0;
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

```suggestion
```
Redundant (https://tip.golang.org/doc/go1.22#linker)
