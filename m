From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: init at 0.42.0
Date: Wed, 04 Nov 2026 22:20:52 +0000
Message-ID: <569784.rc4474076115@nixpkgs.nixlore.dev>
In-Reply-To: <569784.rc4461407256@nixpkgs.nixlore.dev>
References: <569784@nixpkgs.nixlore.dev> <569784.rc4461407256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569784#discussion_r4474076115
X-GitHub-Login: attilaolah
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

See my comment above.
