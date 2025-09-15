From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcpuid: 0.8.0 -> 0.8.1
Date: Mon, 15 Sep 2025 05:12:24 +0000
Message-ID: <435108.c3290513842@nixpkgs.nixlore.dev>
In-Reply-To: <435108@nixpkgs.nixlore.dev>
References: <435108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435108#issuecomment-3290513842
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed build succeeds on Nix Community builder.

```
[johnrtitor@build01:~]$ nix build github:nixos/nixpkgs/refs/pull/435108/merge#lixPackageSets.git.lix --impure --print-out-paths
/nix/store/wgmdd0amdzyg6ar96fmwgprcrm5nsfkb-lix-2.94.0-pre-20250807_8bbd5e1d0df9-man
/nix/store/14xxg42zgrf503k953bknpgbijks8r5c-lix-2.94.0-pre-20250807_8bbd5e1d0df9
```
