From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helion: init at 1.1.0.0
Date: Sat, 22 Aug 2026 16:03:46 +0000
Message-ID: <554503.rc3836426447@nixpkgs.nixlore.dev>
In-Reply-To: <554503.patch.504a37201a40@nixpkgs.nixlore.dev>
References: <554503@nixpkgs.nixlore.dev> <554503.patch.504a37201a40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554503#discussion_r3836426447
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helion/package.nix b/pkgs/by-name/he/helion/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +  doCheck = true;
> +  testProjectFile = "Tests/Tests.csproj";
> +
> +  postInstall = ''
> +    install -Dm644 Assets/Misc/Helion.desktop -t $out/share/applications
> +    install -Dm644 Assets/Misc/helion.svg $out/share/icons/hicolor/scalable/apps/Helion.svg
> +  '';

Both can be `-Dm444` if I'm not mistaken.
