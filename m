From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fira: correct references from 'bboxtype' to 'carrois'
Date: Mon, 15 Dec 2025 01:37:10 +0000
Message-ID: <470694.rc2617705055@nixpkgs.nixlore.dev>
In-Reply-To: <470694.patch.f8f771c167af@nixpkgs.nixlore.dev>
References: <470694@nixpkgs.nixlore.dev> <470694.patch.f8f771c167af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470694#discussion_r2617705055
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fira-go/package.nix b/pkgs/by-name/fi/fira-go/package.nix

```diff
-     mkdir -p $out/share/fonts/opentype
-     mv Fonts/FiraGO_OTF_1001/{Roman,Italic}/*.otf \
-       $out/share/fonts/opentype
+     install --mode=-x -Dt $out/share/fonts/opentype Download_Folder_FiraGO*/Fonts/FiraGO_OTF*/*/*.otf
```
