From: "dvaerum" <dvaerum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cobang: 1.9.1 -> 2.2.0
Date: Mon, 01 Dec 2025 20:24:55 +0000
Message-ID: <466857.c3598688051@nixpkgs.nixlore.dev>
In-Reply-To: <466857@nixpkgs.nixlore.dev>
References: <466857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466857#issuecomment-3598688051
X-GitHub-Login: dvaerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Besides needing to add qrcode, [hongquan/CoBang#135](https://github.com/hongquan/CoBang/issues/135)

Yep I can confirm
```
[nix-shell:~/.cache/nixpkgs-review/pr-466857-2]$ cobang
Traceback (most recent call last):
  File "/nix/store/r4n45fs3iji4x8jjpvxgf97d053mhbd0-cobang-2.2.0/bin/.cobang-wrapped", line 45, in <module>
    from cobang import app
  File "/nix/store/r4n45fs3iji4x8jjpvxgf97d053mhbd0-cobang-2.2.0/share/cobang/cobang/app.py", line 50, in <module>
    from .window import CoBangWindow
  File "/nix/store/r4n45fs3iji4x8jjpvxgf97d053mhbd0-cobang-2.2.0/share/cobang/cobang/window.py", line 43, in <module>
    from .pages.generator import GeneratorPage
  File "/nix/store/r4n45fs3iji4x8jjpvxgf97d053mhbd0-cobang-2.2.0/share/cobang/cobang/pages/generator.py", line 29, in <module>
    import qrcode
ModuleNotFoundError: No module named 'qrcode'
```
