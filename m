From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vigil: init at 0-unstable-2026-01-04
Date: Tue, 07 Apr 2026 17:58:40 +0000
Message-ID: <506654.rc3046925267@nixpkgs.nixlore.dev>
In-Reply-To: <506654.patch.48a017c9d588@nixpkgs.nixlore.dev>
References: <506654@nixpkgs.nixlore.dev> <506654.patch.48a017c9d588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506654#discussion_r3046925267
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vigil/package.nix b/pkgs/by-name/vi/vigil/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  dontSetZigDefaultFlags = true;
> +
> +  nativeBuildInputs = [
> +    zig
> +  ];
> +
> +  meta = {
> +    description = "A clean, fast build watcher for Zig";

```suggestion
    description = "Clean, fast build watcher for Zig";
```
