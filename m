From: "pillowtrucker" <pillowtrucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crow-translate: 3.1.0 -> 4.0.2
Date: Fri, 12 Sep 2025 17:09:34 +0000
Message-ID: <441512.rc2344950941@nixpkgs.nixlore.dev>
In-Reply-To: <441512.rc2344419885@nixpkgs.nixlore.dev>
References: <441512@nixpkgs.nixlore.dev> <441512.rc2344419885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441512#discussion_r2344950941
X-GitHub-Login: pillowtrucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crow-translate/package.nix b/pkgs/by-name/cr/crow-translate/package.nix
> @@ -5,65 +5,86 @@
> [...]
> +  kdePackages,
> +  ffmpeg-headless,
> +  fmt,
> +  spdlog,
> +  onnxruntime,
> +  bison,
> +  flex,
> +  sonic,

at some point espeak-ng tried to download sonic if it wasn't present, even though it doesn't actually use it, and failed on nix, I think I patched that out though, I'll double-check
