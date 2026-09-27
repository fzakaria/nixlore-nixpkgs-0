From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtp-mount: init at 0.5.0
Date: Sun, 27 Sep 2026 15:34:08 +0000
Message-ID: <566277.rc4115923550@nixpkgs.nixlore.dev>
In-Reply-To: <566277.patch.4be71bc08e07@nixpkgs.nixlore.dev>
References: <566277@nixpkgs.nixlore.dev> <566277.patch.4be71bc08e07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566277#discussion_r4115923550
X-GitHub-Login: SuperSandro2000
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

Can we just skip that one?
