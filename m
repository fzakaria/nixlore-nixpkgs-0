From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] wusel: init of package and module
Date: Sat, 03 Oct 2026 16:46:54 +0000
Message-ID: <562467.rc4173982353@nixpkgs.nixlore.dev>
In-Reply-To: <562467.patch.e107847bfc72@nixpkgs.nixlore.dev>
References: <562467@nixpkgs.nixlore.dev> <562467.patch.e107847bfc72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562467#discussion_r4173982353
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wu/wusel/package.nix b/pkgs/by-name/wu/wusel/package.nix
> @@ -0,0 +1,170 @@
> [...]
> +    rm -f $out/share/applications/mimeinfo.cache
> +
> +    # Systemd *user* unit template: one instance per account (wusel@default,
> +    # wusel@work, …). Path hardcoded — see the matching note in the spec.
> +    install -Dm644 packaging/rpm/wusel@.service \
> +      $out/lib/systemd/user/wusel@.service
> +
> +    popd

```suggestion
```

Can be removed if `$src` not used, see above
