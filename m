From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] checkBinaryArchHook: init
Date: Sun, 14 Dec 2025 10:07:47 +0000
Message-ID: <467183.rc2616892930@nixpkgs.nixlore.dev>
In-Reply-To: <467183.patch.19a9f7dd2d03@nixpkgs.nixlore.dev>
References: <467183@nixpkgs.nixlore.dev> <467183.patch.19a9f7dd2d03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467183#discussion_r2616892930
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/check-binary-arch.py b/pkgs/build-support/setup-hooks/check-binary-arch.py

Why did you choose to write a python script instead of relying on e.g. `readelf`, `file`, `objdump`? If this hook becomes default in future, we have to add python to early dependencies for this.

And also this script doesn't support darwin I suppose?
