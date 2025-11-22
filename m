From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bloodhound-ce: init at 8.3.1
Date: Sat, 22 Nov 2025 04:28:38 +0000
Message-ID: <461387.rc2552039609@nixpkgs.nixlore.dev>
In-Reply-To: <461387.patch.0dfed49768d2@nixpkgs.nixlore.dev>
References: <461387@nixpkgs.nixlore.dev> <461387.patch.0dfed49768d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461387#discussion_r2552039609
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bloodhound-ce/package.nix b/pkgs/by-name/bl/bloodhound-ce/package.nix
> @@ -0,0 +1,227 @@
> [...]
> +      runHook preInstall
> +      cp -r cmd/ui/dist $out
> +      runHook postInstall
> +    '';
> +  });
> +
> +  ##############################################################################
> +

```suggestion
```
