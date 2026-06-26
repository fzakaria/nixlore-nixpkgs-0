From: "pwnwriter" <pwnwriter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] box-cli: init at 0.1.112
Date: Fri, 26 Jun 2026 18:22:00 +0000
Message-ID: <535650.rc3483342631@nixpkgs.nixlore.dev>
In-Reply-To: <535650.rc3482579010@nixpkgs.nixlore.dev>
References: <535650@nixpkgs.nixlore.dev> <535650.rc3482579010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535650#discussion_r3483342631
X-GitHub-Login: pwnwriter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/box-cli/sources.nix b/pkgs/by-name/bo/box-cli/sources.nix
> @@ -0,0 +1,22 @@
> +# NOTE:
> +# To update: run `nix-prefetch-url` for each platform URL and convert to SRI hash.
> +# URLs: https://ascii.dev/api/box/cli/download?platform={platform}&channel=ascii-prod
> +# Last updated: 2026-06-26
> +{
> +  x86_64-linux = {
> +    url = "https://ascii.dev/api/box/cli/download?platform=linux-x64&channel=ascii-prod";

it's using a GitHub releases url now, waiting for the approval !
