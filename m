From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playball: init at 3.2.0
Date: Fri, 21 Nov 2025 06:11:20 +0000
Message-ID: <449374.rc2548654104@nixpkgs.nixlore.dev>
In-Reply-To: <449374.patch.1803ac17ae51@nixpkgs.nixlore.dev>
References: <449374@nixpkgs.nixlore.dev> <449374.patch.1803ac17ae51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449374#discussion_r2548654104
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/playball/package.nix b/pkgs/by-name/pl/playball/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/paaatrick/playball/releases/tag/v${version}";
> +    description = "Watch MLB games from the comfort of your own terminal";
> +    mainProgram = "playball";
> +    homepage = "https://github.com/paaatrick/playball";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ nickthegroot ];

```suggestion
  meta = {
    changelog = "https://github.com/paaatrick/playball/releases/tag/v${version}";
    description = "Watch MLB games from the comfort of your own terminal";
    mainProgram = "playball";
    homepage = "https://github.com/paaatrick/playball";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ nickthegroot ];
```
