From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lrcsnc: init at 0.1.0
Date: Thu, 11 Sep 2025 02:38:34 +0000
Message-ID: <441933.rc2338359739@nixpkgs.nixlore.dev>
In-Reply-To: <441933.patch.8e8fd0cdd5d3@nixpkgs.nixlore.dev>
References: <441933@nixpkgs.nixlore.dev> <441933.patch.8e8fd0cdd5d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441933#discussion_r2338359739
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lr/lrcsnc/package.nix b/pkgs/by-name/lr/lrcsnc/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  ldflags = [ "-X lrcsnc/internal/setup.version=${finalAttrs.version}" ];
> +
> +  # The tests require writable cache directories and network access
> +  doCheck = false;
> +
> +  postInstall = ''
> +    install -Dm644 LICENSE $out/share/licenses/${finalAttrs.pname}/LICENSE

```suggestion
    install -Dm644 LICENSE $out/share/licenses/lrcsnc/LICENSE
```
