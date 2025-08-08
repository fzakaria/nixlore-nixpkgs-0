From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ctrld: init at 1.4.5
Date: Fri, 08 Aug 2025 17:56:20 +0000
Message-ID: <431210.rc2263686461@nixpkgs.nixlore.dev>
In-Reply-To: <431210.patch.502fc5e329ba@nixpkgs.nixlore.dev>
References: <431210@nixpkgs.nixlore.dev> <431210.patch.502fc5e329ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431210#discussion_r2263686461
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ct/ctrld/package.nix b/pkgs/by-name/ct/ctrld/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Highly configurable, multi-protocol DNS forwarding proxy";
> +    homepage = "https://github.com/Control-D-Inc/ctrld";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ GustavoWidman ];
> +    platforms = platforms.all;

```suggestion
  meta = {
    description = "Highly configurable, multi-protocol DNS forwarding proxy";
    homepage = "https://github.com/Control-D-Inc/ctrld";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ GustavoWidman ];
    platforms = lib.platforms.all;
```
with lib is outdate
