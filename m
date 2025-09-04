From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beammp-launcher: init at 2.7.0
Date: Thu, 04 Sep 2025 02:04:01 +0000
Message-ID: <439559.rc2320625814@nixpkgs.nixlore.dev>
In-Reply-To: <439559.rc2319817192@nixpkgs.nixlore.dev>
References: <439559@nixpkgs.nixlore.dev> <439559.rc2319817192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439559#discussion_r2320625814
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beammp-launcher/package.nix b/pkgs/by-name/be/beammp-launcher/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  nativeBuildInputs = [
> +    installShellFiles
> +
> +    cmake
> +    curl
> +    httplib
> +    nlohmann_json
> +    openssl

Definitely agree that it should be the default, but unfortunately not everything compiles with it set to true by default so its not

I'm not sure with regards to the second question

For the third, definitely keep it in.
