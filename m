From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noiz2sa: init at 0.52
Date: Mon, 01 Jun 2026 09:29:48 +0000
Message-ID: <526632.rc3333062662@nixpkgs.nixlore.dev>
In-Reply-To: <526632.patch.f7f750bb012d@nixpkgs.nixlore.dev>
References: <526632@nixpkgs.nixlore.dev> <526632.patch.f7f750bb012d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526632#discussion_r3333062662
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noiz2sa/package.nix b/pkgs/by-name/no/noiz2sa/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  meta = with lib; {
> +    description = "Abstract shoot-em-up game";
> +    homepage = "https://gitlab.com/rattboi/noiz2sa";
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ rattboi ];
> +    platforms = platforms.linux;
> +    mainProgram = "noiz2sa";
> +  };

```suggestion
  meta = {
    description = "Abstract shoot-em-up game";
    homepage = "https://gitlab.com/rattboi/noiz2sa";
    license = lib.licenses.bsd2;
    maintainers = with lib.maintainers; [ rattboi ];
    platforms = lib.platforms.linux;
    mainProgram = "noiz2sa";
  };
```
Cleaner this way
