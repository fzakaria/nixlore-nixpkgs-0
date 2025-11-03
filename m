From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jj-stack: init at 1.2.1
Date: Mon, 03 Nov 2025 12:22:47 +0000
Message-ID: <457754.rc2486300358@nixpkgs.nixlore.dev>
In-Reply-To: <457754.patch.ae69bf817d9f@nixpkgs.nixlore.dev>
References: <457754@nixpkgs.nixlore.dev> <457754.patch.ae69bf817d9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457754#discussion_r2486300358
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jj/jj-stack/package.nix b/pkgs/by-name/jj/jj-stack/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  npmDepsHash = "sha256-RVOnxdzSpgyxfS+EZS1oIlX+chUl8GyLXKrmVlEmLPg=";
> +
> +  meta = with lib; {
> +    description = "Stacked PRs on GitHub for Jujutsu";
> +    homepage = "https://github.com/keanemind/jj-stack";
> +    license = licenses.mit;
> +    maintainers = [ lib.maintainers.ozkutuk ];

```suggestion
  meta = {
    description = "Stacked PRs on GitHub for Jujutsu";
    homepage = "https://github.com/keanemind/jj-stack";
    license = lib.licenses.mit;
    maintainers = [ lib.maintainers.ozkutuk ];
```
