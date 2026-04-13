From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: use log levels
Date: Mon, 13 Apr 2026 10:04:27 +0000
Message-ID: <491742.rc3072228361@nixpkgs.nixlore.dev>
In-Reply-To: <491742.rc3072222277@nixpkgs.nixlore.dev>
References: <491742@nixpkgs.nixlore.dev> <491742.rc3072222277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491742#discussion_r3072228361
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/__init__.py b/nixos/lib/test-driver/src/test_driver/__init__.py
> @@ -151,6 +152,13 @@ def main() -> None:
>          help="indicates that the interactive SSH backdoor is active and dumps information about it on start",
>          type=int,
>      )
> +    arg_parser.add_argument(

while on this, it seems like we would duplicate the strings as used in the log level map later. maybe a to-string method in the enum class might help there.
