From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thumbor: init at 7.7.7
Date: Sat, 18 Oct 2025 17:50:07 +0000
Message-ID: <442841.rc2442530693@nixpkgs.nixlore.dev>
In-Reply-To: <442841.rc2415484767@nixpkgs.nixlore.dev>
References: <442841@nixpkgs.nixlore.dev> <442841.rc2415484767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442841#discussion_r2442530693
X-GitHub-Login: h7x4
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

I didn't find any statement about what was actually supported, but from the docs I read I only saw references to `apt`, `/var/thumbor` and how to run it in docker. If it's working on darwin as well (maybe even `unix`?), feel free to mark it as so.
