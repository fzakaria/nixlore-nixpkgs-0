From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_vsrocq-language-server:_2.3.4_=E2=86=92_2.4.3?=
Date: Wed, 27 May 2026 06:54:16 +0000
Message-ID: <523053.rc3308992759@nixpkgs.nixlore.dev>
In-Reply-To: <523053.patch.9f822bb13bb5@nixpkgs.nixlore.dev>
References: <523053@nixpkgs.nixlore.dev> <523053.patch.9f822bb13bb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523053#discussion_r3308992759
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocq-modules/vsrocq-language-server/default.nix b/pkgs/development/rocq-modules/vsrocq-language-server/default.nix

Watch out, this should be (currently, it says `release."2.4.3".rev = "v2.3.4";`):
```suggestion
    release."2.4.3".rev = "v2.4.3";
```

Once this is fixed, make sure to also update the `sha256`.
