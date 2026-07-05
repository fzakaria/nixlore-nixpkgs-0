From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xeus-cpp: init at 0.10.0
Date: Sun, 05 Jul 2026 10:19:54 +0000
Message-ID: <537184.rc3524685485@nixpkgs.nixlore.dev>
In-Reply-To: <537184.rc3520827222@nixpkgs.nixlore.dev>
References: <537184@nixpkgs.nixlore.dev> <537184.rc3520827222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537184#discussion_r3524685485
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/xeus-cpp/default.nix b/pkgs/applications/editors/jupyter-kernels/xeus-cpp/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +{
> +  cpp11-kernel = mkKernelSpec "c++11";
> +  cpp14-kernel = mkKernelSpec "c++14";
> +  cpp17-kernel = mkKernelSpec "c++17";
> +  cpp20-kernel = mkKernelSpec "c++20";
> +  cpp23-kernel = mkKernelSpec "c++23";
> +

Let me resolve this in favor of the longer thread about this above and we can keep discussing there...
