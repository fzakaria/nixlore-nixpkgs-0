From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scs: 3.2.8 -> 3.2.9
Date: Mon, 13 Oct 2025 09:42:16 +0000
Message-ID: <451448.c3396670414@nixpkgs.nixlore.dev>
In-Reply-To: <451448@nixpkgs.nixlore.dev>
References: <451448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451448#issuecomment-3396670414
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i keep getting segfaults on
>
> ```
>  in console_main
>        >   File "/nix/store/ajd03hl68m7yyvlyrsp1p7bqadh3idz0-python3.12-pytest-8.4.1/lib/python3.12/site-packages/pytest/__main__.py", line 9 in <module>
>        >   File "<frozen runpy>", line 88 in _run_code
>        >   File "<frozen runpy>", line 198 in _run_module_as_main
>        > /nix/store/kfznk7max4giph7li1cnvzrqnlqvp49w-pytest-check-hook/nix-support/setup-hook: line 23:   610 Segmentation fault         (core dumped) /nix/store/27fr7ynpilzb7rzmay73g905jbl8br4a-python3-3.12.11/bin/python3.12 "${flagsArray[@]}"
>        For full logs, run:
>          nix log /nix/store/iknvz4hkdhq62jzfcqb6r69dsx06c1s0-python3.12-gym-0.26.2.drv
> error: Cannot build '/nix/store/rysjhxv2zakxvidp5pla9dbxskixc57w-python3.12-brax-0.13.0.drv'.
>        Reason: 1 dependency failed.
>        Output paths:
>          /nix/store/qc4zzwk67fq56yzh8d113xp997lxw9x0-python3.12-brax-0.13.0
> ```
Yes, maybe some inconsistencies/flakiness... I don't think it's a regression though.
