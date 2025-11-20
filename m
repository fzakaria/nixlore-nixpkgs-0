From: "eetwas" <eetwas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jami: fix build
Date: Thu, 20 Nov 2025 08:00:19 +0000
Message-ID: <462889.rc2544754197@nixpkgs.nixlore.dev>
In-Reply-To: <462889.patch.d37882f2a0a9@nixpkgs.nixlore.dev>
References: <462889@nixpkgs.nixlore.dev> <462889.patch.d37882f2a0a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462889#discussion_r2544754197
X-GitHub-Login: eetwas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jami/package.nix b/pkgs/by-name/ja/jami/package.nix
> @@ -127,14 +127,14 @@ stdenv.mkDerivation rec {
> [...]
>      src = fetchFromGitLab {
>        domain = "git.jami.net";
>        owner = "savoirfairelinux";
>        repo = "dhtnet";
> -      rev = "7861b4620b4cec5fa34c5d1bb2b304912730f638";
> -      hash = "sha256-nhGB4u12Ubmc7lLVOAwycRsP+cWzn4A9bYH0+sSBQTg=";
> +      rev = "fa65731577ed4d624ced4c6aa990c91f2e4dd766";
> +      hash = "sha256-wOxtfd8eXDttOIOYk/0ax/L8ndAMq02G3q+CXcQXzpg=";

```diff
-      rev = "7861b4620b4cec5fa34c5d1bb2b304912730f638";
-      hash = "sha256-nhGB4u12Ubmc7lLVOAwycRsP+cWzn4A9bYH0+sSBQTg=";
+      rev = "03c6ce608daf906fc98b82f114b61ebfdeae5dc6";
+      hash = "sha256-VTciKJ1IYtQopdV/TpnuB3T2tipcQjjKDlh2cKGDtRQ=";
```
