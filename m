From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plakar: init at 1.0.3
Date: Sat, 06 Sep 2025 12:59:40 +0000
Message-ID: <440426.rc2327320460@nixpkgs.nixlore.dev>
In-Reply-To: <440426.patch.f8d0dc70c010@nixpkgs.nixlore.dev>
References: <440426@nixpkgs.nixlore.dev> <440426.patch.f8d0dc70c010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440426#discussion_r2327320460
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plakar/package.nix b/pkgs/by-name/pl/plakar/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  meta = {
> +    mainProgram = "plakar";
> +    description = "Backup solution powered by Kloset and ptar.";
> +    homepage = "https://www.plakar.io";
> +    license = lib.licenses.isc;
> +    maintainers = with lib.maintainers; [ qbit ];
> +  };
> +}

Closing the parenthesis opened before `finalAtrs` above
```suggestion
})
```
