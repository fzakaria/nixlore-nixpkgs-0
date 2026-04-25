From: "coolGi69" <coolGi69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steamvr-linux-fixes: init at 0.1.3
Date: Sat, 25 Apr 2026 21:03:12 +0000
Message-ID: <503456.rc3142565477@nixpkgs.nixlore.dev>
In-Reply-To: <503456.patch.09daa4363918@nixpkgs.nixlore.dev>
References: <503456@nixpkgs.nixlore.dev> <503456.patch.09daa4363918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503456#discussion_r3142565477
X-GitHub-Login: coolGi69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steamvr-linux-fixes/package.nix b/pkgs/by-name/st/steamvr-linux-fixes/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +        "implementation_version": "1",
> +        "description": "A Vulkan layer that patches SteamVR's vrcompositor to address issues for wired headsets (Vive, Index, Beyond, PSVR2, etc).",
> +        "disable_environment": {
> +          "DISABLE_STEAMVR_LINUX_FIXES": "1"
> +        }
> +      }
> +    }
> +    EOF

You could fetch this from the [upstream repo](https://github.com/BnuuySolutions/SteamVRLinuxFixes/blob/main/VkLayer_steamvr_linux_fixes.json) and modify the path through that (it is a relative path, so I don't think you'd *need* to, though fact check me on this)
