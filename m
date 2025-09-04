From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zuban: init at 0.0.21
Date: Thu, 04 Sep 2025 18:38:37 +0000
Message-ID: <440133.rc2323128040@nixpkgs.nixlore.dev>
In-Reply-To: <440133.patch.76f5eebb27c4@nixpkgs.nixlore.dev>
References: <440133@nixpkgs.nixlore.dev> <440133.patch.76f5eebb27c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440133#discussion_r2323128040
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zu/zuban/package.nix b/pkgs/by-name/zu/zuban/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Mypy-compatible Python Language Server built in Rust";
> +    homepage = "zubanls.com";

```suggestion
    homepage = "https://zubanls.com";
```
