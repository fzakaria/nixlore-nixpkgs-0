From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkdns: init at 0.7.1
Date: Tue, 16 Dec 2025 17:13:04 +0000
Message-ID: <471386.rc2624098402@nixpkgs.nixlore.dev>
In-Reply-To: <471386.patch.dcbf6a3bcf98@nixpkgs.nixlore.dev>
References: <471386@nixpkgs.nixlore.dev> <471386.patch.dcbf6a3bcf98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471386#discussion_r2624098402
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkdns/package.nix b/pkgs/by-name/pk/pkdns/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  meta = {
> +    description = "DNS server resolving pkarr self-sovereign domains";
> +    homepage = "https://github.com/pubky/pkdns";
> +    license = [ lib.licenses.mit ];
> +    maintainers = with lib.maintainers; [ arikgrahl ];
> +    mainProgram = "pkdns";
> +  };

```suggestion
    platforms = lib.platforms.unix;
  };
```
