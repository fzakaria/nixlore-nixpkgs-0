From: "offsetcyan" <offsetcyan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang-language-platform: 2026-01-15 -> 2026-08-10
Date: Wed, 30 Sep 2026 20:58:58 +0000
Message-ID: <568661.rc4149284242@nixpkgs.nixlore.dev>
In-Reply-To: <568661.rc4145520259@nixpkgs.nixlore.dev>
References: <568661@nixpkgs.nixlore.dev> <568661.rc4145520259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568661#discussion_r4149284242
X-GitHub-Login: offsetcyan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/er/erlang-language-platform/update.sh b/pkgs/by-name/er/erlang-language-platform/update.sh
> @@ -12,8 +12,6 @@ release_json=$(curl_github https://api.github.com/repos/WhatsApp/erlang-language
>  version=$(echo "$release_json" | jq -r '.tag_name')
>  releases=$(echo "$release_json" | jq -r '.assets[] | select(.browser_download_url | test(".tar.gz$")) | .name + ":" + .browser_download_url')
>  
> -update-source-version erlang-language-platform "$version" --file=./pkgs/by-name/er/erlang-language-platform/package.nix

I have just opened a PR that I believe fixes the update script: https://github.com/NixOS/nixpkgs/pull/568779/
