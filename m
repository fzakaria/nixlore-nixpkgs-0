From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Wed, 18 Mar 2026 12:34:47 +0000
Message-ID: <500971.rc2953145256@nixpkgs.nixlore.dev>
In-Reply-To: <500971.r3967354868@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.r3967354868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r2953145256
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/test.py b/pkgs/by-name/ni/nix-required-mounts/test.py
> @@ -0,0 +1,134 @@
> [...]
> +        self.glob_a = self.create_path(f"{self.glob_base}/a")
> +        self.glob_c = self.create_path(f"{self.glob_base}/c")
> +
> +    def tearDown(self):
> +        shutil.rmtree(self.test_dir)
> +
> +    def create_path(self, path_str):
> +        """Helper to create directories/files within the tmp folder."""

```suggestion
        """Helper to create directories within the tmp folder."""
```
