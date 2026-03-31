From: "Aietes" <Aietes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smux: init at 0.3.1
Date: Tue, 31 Mar 2026 23:16:27 +0000
Message-ID: <505348.rc3018931707@nixpkgs.nixlore.dev>
In-Reply-To: <505348.rc3015863433@nixpkgs.nixlore.dev>
References: <505348@nixpkgs.nixlore.dev> <505348.rc3015863433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505348#discussion_r3018931707
X-GitHub-Login: Aietes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smux/package.nix b/pkgs/by-name/sm/smux/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    installShellCompletion --zsh completions/_smux
> +
> +    $out/bin/smux man --dir man
> +    installManPage man/*.1
> +    installManPage man/*.5
> +
> +    wrapProgram $out/bin/smux \
> +      --prefix PATH : ${

This is fixed via https://github.com/NixOS/nixpkgs/pull/505348/commits/eb685fa5ddfe8cf9dedf1cf09996cf7c21e7cbf0
