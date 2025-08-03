From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_w3m:_0.5.3+git20230121_=E2=86=92_0.5.4;_add_toa?= =?utf-8?q?stal_to_maintainers?=
Date: Sun, 03 Aug 2025 11:03:08 +0000
Message-ID: <430585.rc2249927082@nixpkgs.nixlore.dev>
In-Reply-To: <430585.patch.76d0ab5d7479@nixpkgs.nixlore.dev>
References: <430585@nixpkgs.nixlore.dev> <430585.patch.76d0ab5d7479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430585#discussion_r2249927082
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/w3/w3m/package.nix b/pkgs/by-name/w3/w3m/package.nix
> @@ -127,7 +127,10 @@ stdenv.mkDerivation rec {
>      homepage = "https://w3m.sourceforge.net/";
>      changelog = "https://github.com/tats/w3m/blob/v${version}/ChangeLog";

```suggestion
    homepage = "https://git.sr.ht/~rkta/w3m";
    changelog = "https://git.sr.ht/~rkta/w3m/tree/v${version}/item/NEWS";
```
