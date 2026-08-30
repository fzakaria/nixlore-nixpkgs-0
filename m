From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlandPlugins.hypr-dynamic-cursors: 0-unstable-2026-07-21 -> 0-unstable-2026-08-06
Date: Sun, 30 Aug 2026 21:24:02 +0000
Message-ID: <558162.rc3890573565@nixpkgs.nixlore.dev>
In-Reply-To: <558162.patch.8479b43d1328@nixpkgs.nixlore.dev>
References: <558162@nixpkgs.nixlore.dev> <558162.patch.8479b43d1328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558162#discussion_r3890573565
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix
> @@ -7,13 +7,13 @@
> [...]
> +  version = "0-unstable-2026-08-06";
>  
>    src = fetchFromGitHub {
>      owner = "VirtCode";
>      repo = "hypr-dynamic-cursors";
> -    rev = "f5ba36c7622098b53bf62ddb8ddf03b914abbdf8";
> -    hash = "sha256-HKzJtEkafkWjTx35spDp6pm1oClN7vIipJ2wwU4ocNY=";
> +    rev = "5a224284872208b5324759d535d65061043725de";

```suggestion
    rev = "e9056fd4f2b229d9924aa853c4763d6bc314bb34";
```
Prefer pointing to the latest commit https://github.com/VirtCode/hypr-dynamic-cursors/commit/e9056fd4f2b229d9924aa853c4763d6bc314bb34 since the version branches get deleted upstream and this commit hash isn't in `main`.
