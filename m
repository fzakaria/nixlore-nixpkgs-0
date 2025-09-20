From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk,nixos/amdvlk: drop
Date: Sat, 20 Sep 2025 16:54:59 +0000
Message-ID: <444693.rc2365713111@nixpkgs.nixlore.dev>
In-Reply-To: <444693.patch.a0201020e257@nixpkgs.nixlore.dev>
References: <444693@nixpkgs.nixlore.dev> <444693.patch.a0201020e257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444693#discussion_r2365713111
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/gpu-accel.chapter.md b/nixos/doc/manual/configuration/gpu-accel.chapter.md
> @@ -205,19 +187,6 @@ other::---
> [...]
> -Vulkan loads runtimes into its address space using `dlopen`. Mixing an
> -ICD loader mechanism and runtimes from different version of nixpkgs may
> -not work. For example, if the ICD loader uses an older version of glibc
> -than the runtime, the runtime may not be loadable due to missing
> -symbols. Unfortunately, the loader will generally be quiet about such
> -issues.
> -
> -If you suspect that you are running into library version mismatches

This was accidentially removed, re-adding and pushing.
