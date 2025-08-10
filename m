From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar-module-pomodoro: init at 0-unstable-2025-07-28
Date: Sun, 10 Aug 2025 15:54:54 +0000
Message-ID: <432523.rc2265341166@nixpkgs.nixlore.dev>
In-Reply-To: <432523.patch.21c82ffac233@nixpkgs.nixlore.dev>
References: <432523@nixpkgs.nixlore.dev> <432523.patch.21c82ffac233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432523#discussion_r2265341166
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waybar-module-pomodoro/package.nix b/pkgs/by-name/wa/waybar-module-pomodoro/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  cargoHash = "sha256-N1xuKml9cRDix0SOVBKJydTN35EKk+ohnXhInsMG3HY=";
> +
> +  checkPhase = ''
> +    cargo test --release -- --skip test_cache_dir_creation --skip test_store_and_restore --skip test_store_and_restore_mismatched_config
> +  '';
> +
> +  meta = {
> +    description = "A pomodoro timer intended for Waybar";

```suggestion
    description = "Pomodoro timer intended for Waybar";
```
