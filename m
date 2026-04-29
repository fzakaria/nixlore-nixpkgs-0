From: "coolGi69" <coolGi69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steamvr-linux-fixes: init at 0.1.3
Date: Wed, 29 Apr 2026 08:29:38 +0000
Message-ID: <503456.rc3159578850@nixpkgs.nixlore.dev>
In-Reply-To: <503456.rc3142473982@nixpkgs.nixlore.dev>
References: <503456@nixpkgs.nixlore.dev> <503456.rc3142473982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503456#discussion_r3159578850
X-GitHub-Login: coolGi69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steamvr-linux-fixes/package.nix b/pkgs/by-name/st/steamvr-linux-fixes/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +      wired headsets (Vive, Index, Beyond, PSVR2, etc), applying fixes such as correct
> +      refresh rate support, frame presentation latency via VK_KHR_present_wait,
> +      FIFO_LATEST_READY on NVIDIA, swapchain usage flags for Mesa, and a crash
> +      on zero-sized texture allocation.
> +
> +      Add to programs.steam.extraPackages to use with Steam on NixOS. The layer
> +      activates automatically via the Vulkan implicit layer mechanism and can be
> +      disabled at runtime by setting DISABLE_STEAMVR_LINUX_FIXES=1.

I was mainly meaning that this should probably be documented if you're documenting setting this option. What do you mean by "add it to Steam"?
