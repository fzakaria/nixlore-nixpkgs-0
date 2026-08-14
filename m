From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vector-blf: init at 2.4.2
Date: Fri, 14 Aug 2026 06:12:09 +0000
Message-ID: <551146.rc3781503784@nixpkgs.nixlore.dev>
In-Reply-To: <551146.patch.5190a5acb04e@nixpkgs.nixlore.dev>
References: <551146@nixpkgs.nixlore.dev> <551146.patch.5190a5acb04e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551146#discussion_r3781503784
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vector-blf/package.nix b/pkgs/by-name/ve/vector-blf/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  meta = {
> +    description = "This is a library to access Binary Log File (BLF) files from Vector Informatik";
> +    homepage = "https://github.com/Technica-Engineering/vector_blf";
> +    changelog = "https://github.com/Technica-Engineering/vector_blf/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [
> +      AhmedAmr
> +    ];

Please add the ngi team as well:

```suggestion
    maintainers = with lib.maintainers; [
      AhmedAmr
    ];
    teams = with lib.teams; [ ngi ];
```
