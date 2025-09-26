From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] storii: init at 0-unstable-2025-09-26
Date: Fri, 26 Sep 2025 23:09:09 +0000
Message-ID: <446398.rc2383645844@nixpkgs.nixlore.dev>
In-Reply-To: <446398.patch.92d345551b84@nixpkgs.nixlore.dev>
References: <446398@nixpkgs.nixlore.dev> <446398.patch.92d345551b84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446398#discussion_r2383645844
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/storii/package.nix b/pkgs/by-name/st/storii/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    mv $out/bin/storii-cli $out/bin/storii
> +  '';
> +
> +  meta = {
> +    description = "A secret manager written in golang";
> +    homepage = "https://github.com/b2dennis/storii";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ];

need a maintainer
