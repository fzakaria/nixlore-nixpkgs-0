From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leet-helix: init at 0.2.3-unstable-2026-02-24
Date: Tue, 24 Feb 2026 03:01:19 +0000
Message-ID: <492301.rc2844225314@nixpkgs.nixlore.dev>
In-Reply-To: <492301.patch.52e826e1b4b0@nixpkgs.nixlore.dev>
References: <492301@nixpkgs.nixlore.dev> <492301.patch.52e826e1b4b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492301#discussion_r2844225314
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leet-helix/package.nix b/pkgs/by-name/le/leet-helix/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  fetchFromGitHub,
> +  python3Packages,
> +  nix-update-script,
> +}:
> +
> +python3Packages.buildPythonApplication {
> +  pname = "leet-helix";
> +  version = "0-unstable-2026-02-19";

Even if they don't have tagged releases, they still have in-code versioning, see [LeetHelix/pyproject.toml](https://github.com/Jarrlist/LeetHelix/blob/main/pyproject.toml#L7)

`a7d6193` point to `0.2.2`, but `0.2.3` is out if you wanna bump

```suggestion
  version = "0.2.2";
```
