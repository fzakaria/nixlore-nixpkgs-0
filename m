From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: init at 0.42.0
Date: Tue, 03 Nov 2026 22:51:37 +0000
Message-ID: <569784.rc4461407256@nixpkgs.nixlore.dev>
In-Reply-To: <569784.patch.fe5bb9f9110f@nixpkgs.nixlore.dev>
References: <569784@nixpkgs.nixlore.dev> <569784.patch.fe5bb9f9110f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569784#discussion_r4461407256
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headroom/package.nix b/pkgs/by-name/he/headroom/package.nix
> @@ -0,0 +1,296 @@
> [...]
> +    tiktokenEncodings
> +  ];
> +
> +  pythonImportsCheck = [ "headroom" ];
> +
> +  disabledTests = [
> +    # These tests cover service/process management or platform behavior untestable in the test sandbox.
> +    "test_bash_native_installer_supports_persistent_docker_lifecycle"

same here as below, If those are clustered in one or two files, I'd rather disable that entire file
