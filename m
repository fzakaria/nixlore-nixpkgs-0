From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pluginval: init at 1.0.4
Date: Sat, 13 Sep 2025 13:06:57 +0000
Message-ID: <442616.rc2346594393@nixpkgs.nixlore.dev>
In-Reply-To: <442616.patch.8d665b5b7aa2@nixpkgs.nixlore.dev>
References: <442616@nixpkgs.nixlore.dev> <442616.patch.8d665b5b7aa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442616#discussion_r2346594393
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/pluginval/package.nix b/pkgs/by-name/pl/pluginval/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    install -Dm755 pluginval_artefacts/Debug/pluginval $out/bin/pluginval
> +  '';
> +  meta = with lib; {
> +    description = "Cross-platform plugin validator and tester for audio plugins";
> +    homepage = "https://github.com/Tracktion/pluginval";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ magnetophon ];
> +    platforms = platforms.unix;

Better say linux first.  We can add darwin support later.
