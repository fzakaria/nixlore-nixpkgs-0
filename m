From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] or-tools: 9.12 -> 9.14
Date: Wed, 12 Nov 2025 13:50:16 +0000
Message-ID: <458786.rc2518390958@nixpkgs.nixlore.dev>
In-Reply-To: <458786.rc2518351204@nixpkgs.nixlore.dev>
References: <458786@nixpkgs.nixlore.dev> <458786.rc2518351204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458786#discussion_r2518390958
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/or-tools/pybind11-setup-hook.sh b/pkgs/by-name/or/or-tools/pybind11-setup-hook.sh
> @@ -0,0 +1,12 @@
> +# Tell the pybind11 CMake module where to find host platform Python. This is
> +# required when cross-compiling.

Check the commit history, I simply restored the old pybind11 expression from nixpkgs.
