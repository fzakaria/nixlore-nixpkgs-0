From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] millennium: init at 3.6.2
Date: Sun, 18 Oct 2026 17:49:55 +0000
Message-ID: <538226.rc4308047819@nixpkgs.nixlore.dev>
In-Reply-To: <538226.patch.4e6076943313@nixpkgs.nixlore.dev>
References: <538226@nixpkgs.nixlore.dev> <538226.patch.4e6076943313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538226#discussion_r4308047819
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/millennium/package.nix b/pkgs/by-name/mi/millennium/package.nix
> @@ -0,0 +1,178 @@
> [...]
> +    pkg-config
> +    bun
> +    nodejs
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "DISTRO_NIX" true)
> +    (lib.cmakeBool "MILLENNIUM_BUILD_TESTS" false)

Any particular reason we aren't enabling tests? I haven't look into what they actually are, but I'm assuming they break in the sandbox.
