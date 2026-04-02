From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulumi: 3.192.0 -> 3.229.0
Date: Thu, 02 Apr 2026 18:35:55 +0000
Message-ID: <506078.rc3029681254@nixpkgs.nixlore.dev>
In-Reply-To: <506078.patch.467e1e1bc344@nixpkgs.nixlore.dev>
References: <506078@nixpkgs.nixlore.dev> <506078.patch.467e1e1bc344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506078#discussion_r3029681254
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulumi/package.nix b/pkgs/by-name/pu/pulumi/package.nix
> @@ -117,6 +126,9 @@ buildGoModule (finalAttrs: {
>          "TestGeneratePackageTwo"
>          "TestParseAndRenderDocs"
>          "TestImportResourceRef"
> +
> +        # Fetches remote asset from raw.githubusercontent.com; no network in sandbox.

```suggestion
        # Fetches remote asset from raw.githubusercontent.com.
```
