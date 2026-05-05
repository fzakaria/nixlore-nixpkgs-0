From: "KitsuneDev" <KitsuneDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steamvr-linux-fixes: init at 0.1.3
Date: Tue, 05 May 2026 19:39:47 +0000
Message-ID: <503456.rc3191092157@nixpkgs.nixlore.dev>
In-Reply-To: <503456.rc3142565477@nixpkgs.nixlore.dev>
References: <503456@nixpkgs.nixlore.dev> <503456.rc3142565477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503456#discussion_r3191092157
X-GitHub-Login: KitsuneDev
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

Okay, I'll change it to use the upstream one. Sadly the Vulkan loader seems to have a bad time without using the full path.
