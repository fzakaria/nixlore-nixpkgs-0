From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: use nvidia-modprobe to create device nodes
Date: Sat, 17 Oct 2026 15:39:25 +0000
Message-ID: <574587.c6235910915@nixpkgs.nixlore.dev>
In-Reply-To: <574587@nixpkgs.nixlore.dev>
References: <574587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574587#issuecomment-6235910915
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m not happy with the current approach. The `nvidia-modprobe` version is tied to the NVIDIA driver version, so I’ll update #566223 to ensure that the matching version is used.
