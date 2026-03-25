From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.heatmiserneo: init at 3.2.2
Date: Wed, 25 Mar 2026 18:29:21 +0000
Message-ID: <440662.rc2990205706@nixpkgs.nixlore.dev>
In-Reply-To: <440662.patch.4b73768dc484@nixpkgs.nixlore.dev>
References: <440662@nixpkgs.nixlore.dev> <440662.patch.4b73768dc484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440662#discussion_r2990205706
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/async-property/default.nix b/pkgs/development/python-modules/async-property/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  pythonImportsCheck = [ "async_property" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/ryananguiano/async_property";
> +    description = "Python decorator for async properties";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ graham33 ];

```suggestion
  meta = {
    homepage = "https://github.com/ryananguiano/async_property";
    description = "Python decorator for async properties";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ graham33 ];
```
