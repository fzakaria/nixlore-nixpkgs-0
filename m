From: "sotormd" <sotormd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tildefriends: init
Date: Sun, 13 Sep 2026 09:12:47 +0000
Message-ID: <550762.rc3999266734@nixpkgs.nixlore.dev>
In-Reply-To: <550762.patch.62e25ac93145@nixpkgs.nixlore.dev>
References: <550762@nixpkgs.nixlore.dev> <550762.patch.62e25ac93145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550762#discussion_r3999266734
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tildefriends/package.nix b/pkgs/by-name/ti/tildefriends/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = {
> +    homepage = "https://tildefriends.net";
> +    description = "A Secure Scuttlebutt decentralized social network client.";
> +    mainProgram = "tildefriends";
> +    license = with lib.licenses; [ mit ];

```suggestion
    license = lib.licenses.mit;
```
another nit
