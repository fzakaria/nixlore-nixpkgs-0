From: "kulczwoj" <kulczwoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixinsight: 1.9.3-20250402 -> 1.9.4-20260522
Date: Wed, 20 May 2026 08:55:08 +0000
Message-ID: <522180.rc3272538602@nixpkgs.nixlore.dev>
In-Reply-To: <522180.rc3272528701@nixpkgs.nixlore.dev>
References: <522180@nixpkgs.nixlore.dev> <522180.rc3272528701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522180#discussion_r3272538602
X-GitHub-Login: kulczwoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixinsight/package.nix b/pkgs/by-name/pi/pixinsight/package.nix

Without it I get "failed to load libvulkan" error:

```
[466456:466479:0520/105033.274942:ERROR:vulkan_instance.cc(112)] Failed to load 'libvulkan.so.1': libvulkan.so.1: cannot open shared object file: No such file or directory
[466456:466479:0520/105033.274958:ERROR:vulkan_implementation_qt.cpp(41)] Failed to initialize vulkan instance
[466456:466479:0520/105033.274962:ERROR:gpu_init.cc(1245)] Failed to create and initialize Vulkan implementation.
```
