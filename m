From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: 153 -> 154.3
Date: Mon, 16 Feb 2026 17:42:01 +0000
Message-ID: <488275.rc2813482843@nixpkgs.nixlore.dev>
In-Reply-To: <488275.patch.058e24c9becd@nixpkgs.nixlore.dev>
References: <488275@nixpkgs.nixlore.dev> <488275.patch.058e24c9becd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488275#discussion_r2813482843
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mindustry/package.nix b/pkgs/by-name/mi/mindustry/package.nix

We might also want to rebuild `Arc/arc-core/unsafe/unsafe.jar`.

Edit 3: removed all of the other edits because they didn't lead to anything

```suggestion
    gradle recompileUnsafe
    gradle jnigenBuild -x jnigenBuildAndroid -x jnigenBuildWindows -x jnigenBuildWindows64
```
