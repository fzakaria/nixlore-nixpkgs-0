From: "paulchen5" <paulchen5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btp-cli: init at 2.116.2
Date: Tue, 25 Aug 2026 15:59:09 +0000
Message-ID: <556101.rc3854824083@nixpkgs.nixlore.dev>
In-Reply-To: <556101.rc3852310005@nixpkgs.nixlore.dev>
References: <556101@nixpkgs.nixlore.dev> <556101.rc3852310005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556101#discussion_r3854824083
X-GitHub-Login: paulchen5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bt/btp-cli/package.nix b/pkgs/by-name/bt/btp-cli/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +  inherit (manifest) version;
> +
> +  src = fetchurl {
> +    url = platformManifestEntry.url;
> +    sha1 = platformManifestEntry.sha1;
> +    curlOptsList = [
> +      "--cookie"
> +      "eula_3_2_agreed=tools.hana.ondemand.com/developer-license-3_2.txt"

I mean idk 😅 However Homebrew is doing the same thing: https://github.com/Homebrew/homebrew-cask/blob/3300f10b34ce324a37ad56edd7468a3201863441/Casks/b/btp.rb#L11-L14
