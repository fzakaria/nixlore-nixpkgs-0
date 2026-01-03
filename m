From: "heini" <heini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: amdgpu regression causing freezes, fix available upstream
Date: Sat, 03 Jan 2026 21:09:05 +0000
Message-ID: <466945.c3707358358@nixpkgs.nixlore.dev>
In-Reply-To: <466945@nixpkgs.nixlore.dev>
References: <466945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466945#issuecomment-3707358358
X-GitHub-Login: heini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe related: After updating to 25.11, I encounter a black screen with only a white cursor in the upper left corner as soon as `display-manager.service` is started. The system works fine as long as it's console-only. The GPU is
> 01:05.0 VGA compatible controller: Advanced Micro Devices, Inc. [AMD/ATI] RS780L [Radeon 3000]
