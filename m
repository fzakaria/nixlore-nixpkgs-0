From: "agustinmista" <agustinmista@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtp-mount: init at 0.5.0
Date: Sun, 27 Sep 2026 18:01:53 +0000
Message-ID: <566277.rc4116370623@nixpkgs.nixlore.dev>
In-Reply-To: <566277.rc4115923550@nixpkgs.nixlore.dev>
References: <566277@nixpkgs.nixlore.dev> <566277.rc4115923550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566277#discussion_r4116370623
X-GitHub-Login: agustinmista
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mt/mtp-mount/package.nix b/pkgs/by-name/mt/mtp-mount/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  cargoHash = "sha256-4aUbMWeCbWoLJaqtANUjts0hXoe1HR85M0I75niHmqQ=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ fuse3 ];
> +
> +  # test_unregistering_a_virtual_device_does_not_disconnect_an_open_one fails in the sandbox

Fixed this in https://github.com/NixOS/nixpkgs/commit/4be71bc08e0798da73425ed341cbef8c40e7e3e2.
