From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Tue, 14 Jul 2026 12:36:16 +0000
Message-ID: <535285.rc3578983277@nixpkgs.nixlore.dev>
In-Reply-To: <535285.rc3572965315@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev> <535285.rc3572965315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#discussion_r3578983277
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esphome-device-builder/package.nix b/pkgs/by-name/es/esphome-device-builder/package.nix
> @@ -0,0 +1,175 @@
> [...]
> +  # Needed for tests
> +  __darwinAllowLocalNetworking = true;
> +
> +  pytestFlags = [
> +    "--timeout=30"
> +  ];
> +
> +  preCheck = ''

done
