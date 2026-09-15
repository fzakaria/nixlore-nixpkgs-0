From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geph: 0.2.102 -> 0.3.10
Date: Tue, 15 Sep 2026 16:20:31 +0000
Message-ID: <563563.rc4017825186@nixpkgs.nixlore.dev>
In-Reply-To: <563563.patch.2fa76ab9a186@nixpkgs.nixlore.dev>
References: <563563@nixpkgs.nixlore.dev> <563563.patch.2fa76ab9a186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563563#discussion_r4017825186
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geph/package.nix b/pkgs/by-name/ge/geph/package.nix
> @@ -73,6 +64,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      # Wrong test
>      "--skip=traffcount::tests::test_traffic_count_basic"
>      # Requires network
> +    "--skip=china::tests::resolve_baidu_via_alidns"

"--skip=vpn::macos::discovery::tests::live_primary_v4"
"--skip=vpn::macos::discovery::tests::live_physical_service_v4"
