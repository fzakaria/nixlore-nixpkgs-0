From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_vsrocq-language-server:_2.3.4_=E2=86=92_2.4.3?=
Date: Fri, 22 May 2026 14:40:00 +0000
Message-ID: <523053.rc3289148913@nixpkgs.nixlore.dev>
In-Reply-To: <523053.rc3289084978@nixpkgs.nixlore.dev>
References: <523053@nixpkgs.nixlore.dev> <523053.rc3289084978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523053#discussion_r3289148913
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocq-modules/vsrocq-language-server/default.nix b/pkgs/development/rocq-modules/vsrocq-language-server/default.nix

Actually, nvm, you should add two new lines, and not edit the existing ones:
```
 release."2.4.3".rev = "v2.4.3";
 release."2.4.3".sha256 = "sha256-R/fpTiYZ9uvtKQcWD4jwUZPvUrcdvHc/wpoTrdkEQoQ=";
```
