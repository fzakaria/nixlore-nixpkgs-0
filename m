From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/qemu-vm: port more tasks from start script into `run-qemu`
Date: Tue, 01 Dec 2026 02:11:41 +0000
Message-ID: <591759.rc4748291800@nixpkgs.nixlore.dev>
In-Reply-To: <591759.patch.4a99cdd38ca8@nixpkgs.nixlore.dev>
References: <591759@nixpkgs.nixlore.dev> <591759.patch.4a99cdd38ca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591759#discussion_r4748291800
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/run-qemu/run_qemu/__init__.py b/nixos/modules/virtualisation/run-qemu/run_qemu/__init__.py
> @@ -0,0 +1,224 @@
> [...]
> +        "--empty-disk-images",
> +        nargs="+",
> +        type=int,
> +        default=[],
> +        help="Empty disk images to create. Each value is the size in MiB.",
> +    )
> +    parser.add_argument(
> +        "--virtiofs_dir",

nit: maybe --virtiofs-dir to match the style of other options?
