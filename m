From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: 153 -> 154.3
Date: Mon, 16 Feb 2026 19:27:06 +0000
Message-ID: <488275.rc2813790722@nixpkgs.nixlore.dev>
In-Reply-To: <488275.patch.058e24c9becd@nixpkgs.nixlore.dev>
References: <488275@nixpkgs.nixlore.dev> <488275.patch.058e24c9becd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488275#discussion_r2813790722
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mindustry/package.nix b/pkgs/by-name/mi/mindustry/package.nix

```suggestion
    rm -r Arc/backends/backend-*/libs/*
    rm -f Arc/arc-core/unsafe/unsafe.jar
```
