From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages: set runpath on nvidia_drv.so
Date: Sun, 29 Nov 2026 16:16:23 +0000
Message-ID: <594882.rc4732158207@nixpkgs.nixlore.dev>
In-Reply-To: <594882.patch.d45e45ca632d@nixpkgs.nixlore.dev>
References: <594882@nixpkgs.nixlore.dev> <594882.patch.d45e45ca632d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594882#discussion_r4732158207
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh

How about `-name '*.so.*' -o -name '*.so'` here, instead of the explicit patchelf above?
