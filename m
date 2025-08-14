From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aegis-rs: init at 0.4.0
Date: Thu, 14 Aug 2025 11:17:39 +0000
Message-ID: <431714.rc2276335916@nixpkgs.nixlore.dev>
In-Reply-To: <431714.patch.7ba7edad0309@nixpkgs.nixlore.dev>
References: <431714@nixpkgs.nixlore.dev> <431714.patch.7ba7edad0309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431714#discussion_r2276335916
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aegis-rs/package.nix b/pkgs/by-name/ae/aegis-rs/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  meta = {
> +    description = "CLI tool for generating OTP codes from Aegis Authenticator vault backups";
> +    homepage = "https://github.com/Granddave/aegis-rs";
> +    changelog = "https://github.com/Granddave/aegis-rs/releases/tag/v${version}";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ tennox ];
> +    mainProgram = "aegis-rs";
> +    platforms = lib.platforms.all;

`rustPlatform.buildRustPackage` provides a good default for this attribute

```suggestion
```
