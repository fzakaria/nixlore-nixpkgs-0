From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thumbor: init at 7.7.7
Date: Sat, 18 Oct 2025 14:25:20 +0000
Message-ID: <442841.rc2442443700@nixpkgs.nixlore.dev>
In-Reply-To: <442841.rc2415484767@nixpkgs.nixlore.dev>
References: <442841@nixpkgs.nixlore.dev> <442841.rc2415484767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442841#discussion_r2442443700
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thumbor/package.nix b/pkgs/by-name/th/thumbor/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Open-source photo thumbnail service by globo.com";
> +    homepage = "https://github.com/thumbor/thumbor/";
> +    changelog = "https://github.com/thumbor/thumbor/blob/${src.rev}/CHANGELOG";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.sephi ];

Could you be more specific? I’m actually using the package on Darwin and it works fine. It’s especially useful since I’m using it in a dev environment which is also used by collaborators on Darwin.
