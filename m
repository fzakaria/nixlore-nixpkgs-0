From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-required-mounts: support deep symlinks; refactor & test
Date: Wed, 18 Mar 2026 12:32:01 +0000
Message-ID: <500971.rc2953131640@nixpkgs.nixlore.dev>
In-Reply-To: <500971.r3967354868@nixpkgs.nixlore.dev>
References: <500971@nixpkgs.nixlore.dev> <500971.r3967354868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500971#discussion_r2953131640
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/test.py b/pkgs/by-name/ni/nix-required-mounts/test.py
> @@ -0,0 +1,134 @@
> [...]
> +    symlink_parents,
> +    enumerate_patterns,
> +    prune_paths,
> +    discover_reachable_paths,
> +)
> +
> +
> +class TestStringMethods(unittest.TestCase):

```suggestion
class TestNixRequiredMounts(unittest.TestCase):
```
