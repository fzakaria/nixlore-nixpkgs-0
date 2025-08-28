From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raccoin: init at 0.2.0
Date: Thu, 28 Aug 2025 16:11:49 +0000
Message-ID: <437949.rc2307897654@nixpkgs.nixlore.dev>
In-Reply-To: <437949.patch.aa3f01e9bb47@nixpkgs.nixlore.dev>
References: <437949@nixpkgs.nixlore.dev> <437949.patch.aa3f01e9bb47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437949#discussion_r2307897654
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raccoin/package.nix b/pkgs/by-name/ra/raccoin/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    #
> +    #'';
> +    homepage = "https://raccoin.org";
> +    changelog = "https://github.com/bjorn/raccoin/releases/tag/v${version}";
> +    license = licenses.gpl3Only;
> +    mainProgram = "raccoin";
> +    platforms = platforms.linux;
> +    #~ maintainers = with maintainers; [ exampleMaintainer ]; # may need maintainer!

must add yourself to `maintainers/maintainer-list.nix`
