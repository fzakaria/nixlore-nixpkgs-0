From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pywiim: init at 2.3.7; music-assistant: add pywiim to wiim provider; music-assistant: add tebriel as maintainer
Date: Sun, 20 Sep 2026 00:06:21 +0000
Message-ID: <564967.rc4055318972@nixpkgs.nixlore.dev>
In-Reply-To: <564967.patch.93fba70c6818@nixpkgs.nixlore.dev>
References: <564967@nixpkgs.nixlore.dev> <564967.patch.93fba70c6818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564967#discussion_r4055318972
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywiim/default.nix b/pkgs/development/python-modules/pywiim/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  pythonImportsCheck = [ "pywiim" ];
> +
> +  meta = with lib; {
> +    description = "Python library for WiiM/LinkPlay device communication";
> +    homepage = "https://github.com/mjcumming/pywiim";
> +    license = licenses.mit;
> +    platforms = platforms.linux;
> +    maintainers = with lib.maintainers; [ tebriel ];

```suggestion
    maintainers = with lib.maintainers; [ tebriel ];
    mainProgram = "....";
```

One of these?

https://github.com/mjcumming/pywiim/blob/main/pyproject.toml#L60C1-L67C28
