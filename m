From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rode-central: init at 2.0.101-212
Date: Mon, 13 Oct 2025 18:46:54 +0000
Message-ID: <451229.rc2427073089@nixpkgs.nixlore.dev>
In-Reply-To: <451229.rc2426294305@nixpkgs.nixlore.dev>
References: <451229@nixpkgs.nixlore.dev> <451229.rc2426294305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451229#discussion_r2427073089
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rode-central/package.nix b/pkgs/by-name/ro/rode-central/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +    mkdir -p $out/Applications
> +    mv Applications/RODE\ Central.app $out/Applications
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {

DMGs can disappear from the internet, though. It’s not relevant in this case, since it’s unfree anyway and the Internet Archive probably won’t go anywhere, but preserving FODs does have value in general even for binary packages. `signal-desktop-bin` at least doesn’t set `hydraPlatforms`.

Anyway, not trying to start a bikeshedding argument, I’m just not sure this is obvious or consistently‐followed enough to be worth asking people to do when I don’t think it’s a written‐down guideline anywhere.
