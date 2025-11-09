From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_xandikos:_optionally_depend_on_python-systemd_t?= =?utf-8?q?o_support_socket_activ=E2=80=A6?=
Date: Sun, 09 Nov 2025 20:56:35 +0000
Message-ID: <429187.rc2508320960@nixpkgs.nixlore.dev>
In-Reply-To: <429187.patch.76a8aa72fc0b@nixpkgs.nixlore.dev>
References: <429187@nixpkgs.nixlore.dev> <429187.patch.76a8aa72fc0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429187#discussion_r2508320960
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xandikos/package.nix b/pkgs/by-name/xa/xandikos/package.nix
> @@ -23,17 +24,22 @@ python3Packages.buildPythonApplication rec {
> [...]
> +      icalendar
> +      jinja2
> +      multidict
> +      pytz
> +      vobject
> +    ]
> +    ++ lib.optionals withSystemd [
> +      systemd

```suggestion
      systemd-python
```
https://github.com/jelmer/xandikos/blob/v0.2.12/pyproject.toml#L24-L32
