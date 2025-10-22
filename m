From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wanderer: init at 0.21.0, nixos/wanderer: init
Date: Wed, 22 Oct 2025 01:57:39 +0000
Message-ID: <445238.rc2450181470@nixpkgs.nixlore.dev>
In-Reply-To: <445238.patch.fba87d975320@nixpkgs.nixlore.dev>
References: <445238@nixpkgs.nixlore.dev> <445238.patch.fba87d975320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445238#discussion_r2450181470
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wanderer/package.nix b/pkgs/by-name/wa/wanderer/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "wanderer is a self-hosted trail database. Save your adventures!";
> +    mainProgram = "wanderer";
> +    homepage = "https://wanderer.to";
> +    license = licenses.agpl3Only;
> +    maintainers = with maintainers; [ charludo ];

See [description guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes)

```suggestion
    description = "Self-hosted trail database for storing and managing GPS tracking data";
    mainProgram = "wanderer";
    homepage = "https://wanderer.to";
    changelog = "https://wanderer.to/changelog/";
    downloadPage = "https://github.com/Flomp/wanderer";
    license = licenses.agpl3Only;
    maintainers = with maintainers; [ charludo ];
    inherit (wanderer.meta) platforms;
```
