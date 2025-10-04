From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nbtexplorer: init at 2.8.0
Date: Sat, 04 Oct 2025 15:00:15 +0000
Message-ID: <447651.rc2404018748@nixpkgs.nixlore.dev>
In-Reply-To: <447651.patch.4690a101195a@nixpkgs.nixlore.dev>
References: <447651@nixpkgs.nixlore.dev> <447651.patch.4690a101195a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447651#discussion_r2404018748
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nb/nbtexplorer/package.nix b/pkgs/by-name/nb/nbtexplorer/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +      /p:CodePage=65001
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp NBTExplorer/bin/Release/NBTExplorer.exe $out/bin/
> +
> +    cat > $out/bin/nbtexplorer <<EOF

Use `wrapProgram`
