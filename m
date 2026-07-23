From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tabby-terminal: init at 1.0.238
Date: Thu, 23 Jul 2026 13:25:42 +0000
Message-ID: <544039.rc3638441441@nixpkgs.nixlore.dev>
In-Reply-To: <544039.patch.6745a8f4381a@nixpkgs.nixlore.dev>
References: <544039@nixpkgs.nixlore.dev> <544039.patch.6745a8f4381a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544039#discussion_r3638441441
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
> @@ -0,0 +1,147 @@
> [...]
> +    }"
> +  ];
> +
> +  meta = with lib; {
> +    description = "A terminal for a modern age";
> +    homepage = "https://tabby.sh/";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.aliheidary1381 ];

```suggestion
  meta = {
    description = "Terminal for a modern age";
    homepage = "https://tabby.sh/";
    license = lib.licenses.mit;
    maintainers = [ lib.maintainers.aliheidary1381 ];
```
