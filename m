From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel.kernels.linux_rt_*: updates
Date: Sat, 10 Jan 2026 14:38:44 +0000
Message-ID: <478421.rc2678718657@nixpkgs.nixlore.dev>
In-Reply-To: <478421.patch.88520c04cc81@nixpkgs.nixlore.dev>
References: <478421@nixpkgs.nixlore.dev> <478421.patch.88520c04cc81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478421#discussion_r2678718657
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-rt-6.12.nix b/pkgs/os-specific/linux/kernel/linux-rt-6.12.nix
> @@ -0,0 +1,67 @@
> [...]
> +          name = "rt";
> +          patch = fetchurl {
> +            url = "mirror://kernel/linux/kernel/projects/rt/${branch}/older/patch-${version}.patch.xz";
> +            hash = "sha256-+mjg+g8EkSWxudBVjRf1fsW6dNO63XJ2/3y0VQqfGzQ=";
> +          };
> +        };
> +      in
> +      [ rt-patch ] ++ kernelPatches;

Wasn't 6.12 the version that contained any patches upstream already?
