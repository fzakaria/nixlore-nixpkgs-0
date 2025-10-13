From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speakeasy-cli: init at 1.636.3
Date: Mon, 13 Oct 2025 10:31:49 +0000
Message-ID: <451628.rc2425875086@nixpkgs.nixlore.dev>
In-Reply-To: <451628.patch.2bf04e066ffc@nixpkgs.nixlore.dev>
References: <451628@nixpkgs.nixlore.dev> <451628.patch.2bf04e066ffc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451628#discussion_r2425875086
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speakeasy-cli/package.nix b/pkgs/by-name/sp/speakeasy-cli/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    description = "CLI tool for Speakeasy";
> +    homepage = "https://www.speakeasyapi.dev/";
> +    changelog = "https://github.com/speakeasy-api/speakeasy/releases/tag/v${version}";
> +    license = lib.licenses.elastic20;
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    maintainers = with lib.maintainers; [
> +      eveeifyeve
> +      flemzord

CC @flemzord are you still wanting to maintain this?
