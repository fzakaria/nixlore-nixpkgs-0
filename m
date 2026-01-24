From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] better-context: init at 1.0.51
Date: Sat, 24 Jan 2026 19:36:44 +0000
Message-ID: <482995.rc2724529438@nixpkgs.nixlore.dev>
In-Reply-To: <482995.patch.45ddf607791c@nixpkgs.nixlore.dev>
References: <482995@nixpkgs.nixlore.dev> <482995.patch.45ddf607791c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482995#discussion_r2724529438
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/better-context/package.nix b/pkgs/by-name/be/better-context/package.nix
> @@ -0,0 +1,163 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "A better way to get up to date context on libraries/technologies in your projects";
> +    homepage = "https://github.com/davis7dotsh/better-context";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ EloToJaa ];
> +    sourceProvenance = with lib.sourceTypes; [ fromSource ];

```suggestion
```
That's default.
