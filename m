From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multi-scrobbler: init at 0.15.0
Date: Tue, 02 Jun 2026 18:30:11 +0000
Message-ID: <519119.rc3343536566@nixpkgs.nixlore.dev>
In-Reply-To: <519119.patch.c01ad2d366d1@nixpkgs.nixlore.dev>
References: <519119@nixpkgs.nixlore.dev> <519119.patch.c01ad2d366d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519119#discussion_r3343536566
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multi-scrobbler/package.nix b/pkgs/by-name/mu/multi-scrobbler/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +      ListenBrainz, Maloja, Rocksky, teal.fm, and more).  A web interface
> +      on port 9078 (PORT env var) provides status, logs, and OAuth flows.
> +    '';
> +    homepage = "https://github.com/FoxxMD/multi-scrobbler";
> +    changelog = "https://github.com/FoxxMD/multi-scrobbler/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ philocalyst ];
> +    mainProgram = finalAttrs.pname;

```suggestion
    mainProgram = "multi-scrobbler";
```
