From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlctl: init at 0.1.5
Date: Sun, 05 Apr 2026 17:58:31 +0000
Message-ID: <506913.rc3037162831@nixpkgs.nixlore.dev>
In-Reply-To: <506913.patch.44fa3d50ab37@nixpkgs.nixlore.dev>
References: <506913@nixpkgs.nixlore.dev> <506913.patch.44fa3d50ab37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506913#discussion_r3037162831
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wlctl/package.nix b/pkgs/by-name/wl/wlctl/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  cargoHash = "sha256-8LTC5fRdwyXZD8EUz2gR0GTaZuldUTYF/WgAfpMsguM=";
> +
> +  postPatch = ''
> +    rm .cargo/config.toml
> +  '';
> +
> +  meta = {
> +    description = "TUI for managing WiFi using NetworkManager (impala-nm)";

```suggestion
    description = "TUI for managing WiFi using NetworkManager (fork of Impala)";
```
