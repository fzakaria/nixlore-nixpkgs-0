From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trilium: 0.101.3 -> 0.102.0
Date: Fri, 06 Mar 2026 10:05:32 +0000
Message-ID: <496939.rc2894913740@nixpkgs.nixlore.dev>
In-Reply-To: <496939.patch.8c48d2fbcfba@nixpkgs.nixlore.dev>
References: <496939@nixpkgs.nixlore.dev> <496939.patch.8c48d2fbcfba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496939#discussion_r2894913740
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trilium-desktop/package.nix b/pkgs/by-name/tr/trilium-desktop/package.nix

```suggestion
  electron_40,
```
And below. Trilium 0.102 uses [Electron 40](https://github.com/TriliumNext/Trilium/blob/v0.102.0/apps/desktop/package.json#L38)
