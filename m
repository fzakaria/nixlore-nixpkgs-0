From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] or-tools: 9.12 -> 9.14
Date: Wed, 05 Nov 2025 11:01:21 +0000
Message-ID: <458786.rc2493985663@nixpkgs.nixlore.dev>
In-Reply-To: <458786.patch.08ce3cc37760@nixpkgs.nixlore.dev>
References: <458786@nixpkgs.nixlore.dev> <458786.patch.08ce3cc37760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458786#discussion_r2493985663
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/or-tools/0001-Do-not-try-to-copy-pybind11_abseil-status-extension-.patch b/pkgs/by-name/or/or-tools/0001-Do-not-try-to-copy-pybind11_abseil-status-extension-.patch
> @@ -1,34 +1,50 @@
> +From 077295f6ede59d9e2413b2d19f38cf63b64f4fec Mon Sep 17 00:00:00 2001
> +From: =?UTF-8?q?Stefan=20Br=C3=BCns?= <stefan.bruens@rwth-aachen.de>
> +Date: Tue, 21 Oct 2025 17:05:59 +0300
> +Subject: [PATCH] Do not try to copy pybind11_abseil status extension module

cc @StefanBruens, in case you planned to bump this for opensuse, the regenerated patches might be helpful :-)

Also, was there a reason you didn't upstream these so far?
