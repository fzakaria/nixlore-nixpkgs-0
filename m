From: "C0BECTb" <C0BECTb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/telemt: init module
Date: Fri, 10 Apr 2026 08:09:49 +0000
Message-ID: <504272.rc3062993464@nixpkgs.nixlore.dev>
In-Reply-To: <504272.patch.7ce6cde54435@nixpkgs.nixlore.dev>
References: <504272@nixpkgs.nixlore.dev> <504272.patch.7ce6cde54435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504272#discussion_r3062993464
X-GitHub-Login: C0BECTb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/telemt/package.nix b/pkgs/by-name/te/telemt/package.nix
> @@ -20,6 +21,16 @@ rustPlatform.buildRustPackage rec {
>      mainProgram = "telemt";
>      description = "MTProxy for Telegram on Rust + Tokio";

```suggestion
    description = "MTProxy for Telegram";
```
@SuperSandro2000, maybe the description here should be changed too, so that it's the same?
