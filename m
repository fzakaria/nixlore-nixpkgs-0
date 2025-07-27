From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanban-bash: init at 0-unstable-2025-09-16
Date: Sun, 27 Jul 2025 16:50:51 +0000
Message-ID: <428701.rc2234057559@nixpkgs.nixlore.dev>
In-Reply-To: <428701.patch.20f6ac96dcd5@nixpkgs.nixlore.dev>
References: <428701@nixpkgs.nixlore.dev> <428701.patch.20f6ac96dcd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428701#discussion_r2234057559
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanban-bash/package.nix b/pkgs/by-name/ka/kanban-bash/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +      ]}
> +    runHook postInstall
> +  '';
> +  meta = {
> +    homepage = "https://github.com/coderofsalvation/kanban.bash";
> +    platforms = lib.platforms.unix;
> +    mainProgram = "kanban";
> +    maintainers = with lib.maintainers; [ phanirithvij ];

```suggestion
    maintainers = with lib.maintainers; [ phanirithvij ];
    license = lib.licenses.gpl3Plus;
```
https://github.com/coderofsalvation/kanban.bash/blob/325e2c0c3e75f6bb2106d15107559bc1eea6fd5d/kanban#L49-L52
