From: "Lunkentuss" <Lunkentuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kftray: init at 0.27.30
Date: Thu, 16 Jul 2026 00:37:00 +0000
Message-ID: <450805.rc3591726779@nixpkgs.nixlore.dev>
In-Reply-To: <450805.rc3552246653@nixpkgs.nixlore.dev>
References: <450805@nixpkgs.nixlore.dev> <450805.rc3552246653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450805#discussion_r3591726779
X-GitHub-Login: Lunkentuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kf/kftray/package.nix b/pkgs/by-name/kf/kftray/package.nix
> @@ -0,0 +1,146 @@
> [...]
> +        version
> +        src
> +        cargoRoot
> +        ;
> +      hash = cargoHash;
> +    };
> +
> +    pnpmDeps = pnpm_9.fetchDeps {

I have now migrated to pnpm 10. See 58ddd12f6da1dbe12cacba1bdfaa597a99d79c9c and b8dc09b4a9b3c043e6092ad2773ae2f556c3971b.
