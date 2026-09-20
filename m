From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tether: 0.2.19 -> 0.2.34
Date: Sun, 20 Sep 2026 00:20:59 +0000
Message-ID: <564560.rc4055357736@nixpkgs.nixlore.dev>
In-Reply-To: <564560.patch.9bdf7d46a19b@nixpkgs.nixlore.dev>
References: <564560@nixpkgs.nixlore.dev> <564560.patch.9bdf7d46a19b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564560#discussion_r4055357736
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tether/package.nix b/pkgs/by-name/te/tether/package.nix
> @@ -59,14 +61,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      (lib.cmakeFeature "CHROME_MESSAGING_DIR" "etc/chromium/native-messaging-hosts")
>      (lib.cmakeFeature "GOOGLE_CHROME_MESSAGING_DIR" "etc/opt/chrome/native-messaging-hosts")
> -    (lib.cmakeFeature "BLUETOOTHD_PATH" "${bluez}/libexec/bluetooth/bluetoothd")
>      (lib.cmakeBool "TETHER_BUILD_EXTENSIONS" false)
>    ];
>  
>    doCheck = true;
> -  enableParallelChecking = false;

is this safe? I assume it was disabled due to flakyness?
