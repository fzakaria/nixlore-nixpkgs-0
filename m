From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.litex-boards: init 2025.12
Date: Fri, 30 Jan 2026 13:04:09 +0000
Message-ID: <480895.rc2746171470@nixpkgs.nixlore.dev>
In-Reply-To: <480895.patch.db5608a95f73@nixpkgs.nixlore.dev>
References: <480895@nixpkgs.nixlore.dev> <480895.patch.db5608a95f73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480895#discussion_r2746171470
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/litex-boards/default.nix b/pkgs/development/python-modules/litex-boards/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  dependencies = [
> +    litex
> +    litedram
> +    liteeth
> +    litepcie
> +    litesdcard
> +    pythondata-cpu-vexriscv_smp

```suggestion
    pythondata-cpu-vexriscv-smp
```
