From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adbfs-rootless: drop
Date: Mon, 25 May 2026 12:48:02 +0000
Message-ID: <523025.rc3298223358@nixpkgs.nixlore.dev>
In-Reply-To: <523025.rc3292537284@nixpkgs.nixlore.dev>
References: <523025@nixpkgs.nixlore.dev> <523025.rc3292537284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523025#discussion_r3298223358
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -272,6 +272,8 @@ mapAliases {
>    abseil-cpp_202301 = throw "abseil-cpp_202301 has been removed as it was unused in tree"; # Added 2025-08-09
>    abseil-cpp_202501 = throw "abseil-cpp_202501 has been removed as it was unused in tree"; # Added 2025-09-15
>    acd-cli = throw "adc-cli has been removed as it was unmaintained"; # Added 2026-05-02
> +  adb-sync = throw "'adb-sync' has been removed, as it depends on fuse2"; # Added 2026-05-22
> +  adbfs-rootless = throw "'adbfs-rootless' has been removed, as it depends on fuse2"; # Added 2026-05-22

We already use the rust fork. There's this alternative that uses fuse3: https://github.com/mrizaln/madbfs. I can look into packaging it
