From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doxx: init at 0-unstable-2025-08-18
Date: Thu, 21 Aug 2025 23:14:09 +0000
Message-ID: <434616.rc2292314636@nixpkgs.nixlore.dev>
In-Reply-To: <434616.patch.2e3d5310cf60@nixpkgs.nixlore.dev>
References: <434616@nixpkgs.nixlore.dev> <434616.patch.2e3d5310cf60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434616#discussion_r2292314636
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doxx/package.nix b/pkgs/by-name/do/doxx/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  postInstall = ''
> +    rm $out/bin/generate_test_docs
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "TUI document viewer for `docx` files";

```suggestion
    description = "Terminal document viewer for .docx files";
```

copied from upstream
