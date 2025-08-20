From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.beancount-periodic: init at 0.2.1
Date: Wed, 20 Aug 2025 22:06:01 +0000
Message-ID: <435313.rc2289407392@nixpkgs.nixlore.dev>
In-Reply-To: <435313.patch.3ff3aaa44437@nixpkgs.nixlore.dev>
References: <435313@nixpkgs.nixlore.dev> <435313.patch.3ff3aaa44437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435313#discussion_r2289407392
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beancount-periodic/default.nix b/pkgs/development/python-modules/beancount-periodic/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  pythonImportsCheck = [ "beancount_periodic" ];
> +
> +  meta = with lib; {
> +    description = "Beancount plugin to generate periodic transactions";
> +    homepage = "https://github.com/dallaslu/beancount-periodic";
> +    license = with licenses; [ unlicense ];
> +    maintainers = with maintainers; [ polyfloyd ];

```suggestion
  meta = {
    description = "Beancount plugin to generate periodic transactions";
    homepage = "https://github.com/dallaslu/beancount-periodic";
    license = with lib.licenses; [ unlicense ];
    maintainers = with lib.maintainers; [ polyfloyd ];
```
with lib; is outdate
