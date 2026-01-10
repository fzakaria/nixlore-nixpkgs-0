From: "Boosted-Bonobo" <Boosted-Bonobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel.kernels.linux_rt_*: updates
Date: Sat, 10 Jan 2026 15:34:13 +0000
Message-ID: <478421.rc2678761093@nixpkgs.nixlore.dev>
In-Reply-To: <478421.rc2678718657@nixpkgs.nixlore.dev>
References: <478421@nixpkgs.nixlore.dev> <478421.rc2678718657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478421#discussion_r2678761093
X-GitHub-Login: Boosted-Bonobo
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

I have no idea what that is about.
I just wanted to test 6.18 so what I did was what it said in update-rt.sh
