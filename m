From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.legacy_535: 535.261.03 -> 535.274.02
Date: Sun, 30 Nov 2025 19:27:13 +0000
Message-ID: <451618.c3593172336@nixpkgs.nixlore.dev>
In-Reply-To: <451618@nixpkgs.nixlore.dev>
References: <451618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451618#issuecomment-3593172336
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That GPU is still listed among the supported products on https://www.nvidia.com/en-us/drivers/details/257493/

But looking for that message in the open driver makes it look like its related to missing GSP firmware: https://github.com/NVIDIA/open-gpu-kernel-modules/blob/2af9f1f0f7de4988432d4ae875b5858ffdb09cc2/src/nvidia/arch/nvalloc/unix/src/osapi.c#L3568

@doronbehar are you perhaps trying to use the open gpu driver?
