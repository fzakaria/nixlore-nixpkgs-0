From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_cudatext:_1.202.1_=E2=86=92_1.234.4.0?=
Date: Thu, 16 Apr 2026 22:46:08 +0000
Message-ID: <508925.rc3096815517@nixpkgs.nixlore.dev>
In-Reply-To: <508925.patch.3d59bfa4a8da@nixpkgs.nixlore.dev>
References: <508925@nixpkgs.nixlore.dev> <508925.patch.3d59bfa4a8da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508925#discussion_r3096815517
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/cudatext/default.nix b/pkgs/applications/editors/cudatext/default.nix
> @@ -8,6 +8,7 @@
>    libx11,
>  
>    # GTK2/3

```suggestion
  # GTK3
```
gtk2 is pretty old, we should remove that
