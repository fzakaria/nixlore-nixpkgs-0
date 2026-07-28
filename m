From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode{,-desktop}: 1.18.4 -> 1.18.9
Date: Tue, 28 Jul 2026 18:13:07 +0000
Message-ID: <546440.rc3668104143@nixpkgs.nixlore.dev>
In-Reply-To: <546440.patch.fc6181cbaaf8@nixpkgs.nixlore.dev>
References: <546440@nixpkgs.nixlore.dev> <546440.patch.fc6181cbaaf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546440#discussion_r3668104143
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
> @@ -51,6 +51,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>  
>    env = {
>      ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
> +    NODE_OPTIONS = "--max-old-space-size=4096";

Cool, didn't know this would help. Now we won't have to run `nixpkgs-review` additionally locally.
