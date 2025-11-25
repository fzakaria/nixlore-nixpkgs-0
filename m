From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ssm: init at 1.0.1
Date: Tue, 25 Nov 2025 13:44:29 +0000
Message-ID: <464502.rc2560048813@nixpkgs.nixlore.dev>
In-Reply-To: <464502.patch.c44bd148eee4@nixpkgs.nixlore.dev>
References: <464502@nixpkgs.nixlore.dev> <464502.patch.c44bd148eee4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464502#discussion_r2560048813
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/ssm/package.nix b/pkgs/by-name/ss/ssm/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +      SSM helps streamline SSH workflows for developers and system administrators.
> +    '';
> +    homepage = "https://github.com/antonjah/ssm";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ antonjah ];
> +    mainProgram = "ssm";
> +  };
> +}

```suggestion
})
```

don't forget the trailing bracket ❤️
