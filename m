From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 0.15.14 -> 0.15.18
Date: Tue, 28 Oct 2025 06:55:46 +0000
Message-ID: <456364.rc2468130643@nixpkgs.nixlore.dev>
In-Reply-To: <456364.patch.ef82fb7fbf41@nixpkgs.nixlore.dev>
References: <456364@nixpkgs.nixlore.dev> <456364.patch.ef82fb7fbf41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456364#discussion_r2468130643
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -22,12 +22,12 @@ let
> [...]
>    pname = "opencode";
> -  version = "0.15.14";
> +  version = "0.15.18";
>    src = fetchFromGitHub {
>      owner = "sst";
>      repo = "opencode";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-K7TmsJm11uDNjN3fUaapM1A01FmHUSfXMiqOzhLzRI8=";

you will also need to update the output hashes below.
This is what I am using:

https://github.com/numtide/nix-ai-tools/blob/main/.github/workflows/opencode-update.yml
