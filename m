From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neard: 0.19-unstable-2024-07-02 -> 0.20
Date: Tue, 30 Jun 2026 10:55:17 +0000
Message-ID: <534392.rc3498164419@nixpkgs.nixlore.dev>
In-Reply-To: <534392.patch.978ebe0ff8f8@nixpkgs.nixlore.dev>
References: <534392@nixpkgs.nixlore.dev> <534392.patch.978ebe0ff8f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534392#discussion_r3498164419
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neard/package.nix b/pkgs/by-name/ne/neard/package.nix
> @@ -76,10 +75,11 @@ stdenv.mkDerivation {
>    '';
>  
>    meta = {
> +    changelog = "https://github.com/linux-nfc/neard/blob/${finalAttrs.version}/ChangeLog";

```suggestion
    changelog = "https://github.com/linux-nfc/neard/blob/${finalAttrs.src.tag}/ChangeLog";
```

semantically the correct thing
