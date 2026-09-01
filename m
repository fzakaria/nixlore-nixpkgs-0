From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbrr: init at 0.4.0
Date: Tue, 01 Sep 2026 09:13:45 +0000
Message-ID: <557438.rc3902607687@nixpkgs.nixlore.dev>
In-Reply-To: <557438.rc3886141546@nixpkgs.nixlore.dev>
References: <557438@nixpkgs.nixlore.dev> <557438.rc3886141546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557438#discussion_r3902607687
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upbrr/package.nix b/pkgs/by-name/up/upbrr/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/upbrr \
> +      --prefix PATH : ${lib.makeBinPath [ ffmpeg ]}
> +  '';
> +
> +  ldflags = [
> +    "-s"

Done!
