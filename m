From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: fix builds and unbreak on darwin
Date: Sun, 01 Nov 2026 18:01:40 +0000
Message-ID: <581583.rc4436748746@nixpkgs.nixlore.dev>
In-Reply-To: <581583.patch.e93301d968c2@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev> <581583.patch.e93301d968c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583#discussion_r4436748746
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azurehound/package.nix b/pkgs/by-name/az/azurehound/package.nix
> @@ -9,6 +9,7 @@
>  buildGo127Module (finalAttrs: {
>    pname = "azurehound";
>    version = "3.1.3";
> +  __darwinAllowLocalNetworking = true;

This goes near the end of the file, above `meta`, though you could put it next to the check inputs.
