From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pathplanner: init at 2026.1.2
Date: Thu, 21 May 2026 23:24:08 +0000
Message-ID: <499329.rc3284913720@nixpkgs.nixlore.dev>
In-Reply-To: <499329.patch.eecf7a5821cd@nixpkgs.nixlore.dev>
References: <499329@nixpkgs.nixlore.dev> <499329.patch.eecf7a5821cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499329#discussion_r3284913720
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pathplanner/package.nix b/pkgs/by-name/pa/pathplanner/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  meta = with lib; {
> +    description = "FRC motion profile generator and path editor for robots";
> +    homepage = "https://github.com/mjansen4857/pathplanner";
> +    license = licenses.mit;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ colepearson27 ];
> +  };
> +}

```suggestion
})
```
