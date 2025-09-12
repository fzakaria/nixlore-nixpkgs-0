From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abra: init at 0.11.0-beta
Date: Fri, 12 Sep 2025 06:49:06 +0000
Message-ID: <441439.rc2343176942@nixpkgs.nixlore.dev>
In-Reply-To: <441439.patch.5e5fd6f4bc9c@nixpkgs.nixlore.dev>
References: <441439@nixpkgs.nixlore.dev> <441439.patch.5e5fd6f4bc9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441439#discussion_r2343176942
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ab/abra/package.nix b/pkgs/by-name/ab/abra/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    description = "The Co-op Cloud utility belt - command-line tool for Co-op Cloud";
> +    mainProgram = "abra";
> +    homepage = "https://docs.coopcloud.tech/abra";
> +    changelog = "https://git.coopcloud.tech/toolshed/abra/releases/tag/${version}";
> +    platforms = platforms.unix;
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ kolaente ];
> +  };

```suggestion
  meta = {
    description = "The Co-op Cloud utility belt - command-line tool for Co-op Cloud";
    mainProgram = "abra";
    homepage = "https://docs.coopcloud.tech/abra";
    changelog = "https://git.coopcloud.tech/toolshed/abra/releases/tag/${version}";
    platforms = lib.platforms.unix;
    license = lib.licenses.gpl3Plus;
    maintainers = with lib.maintainers; [ kolaente ];
  };
```
