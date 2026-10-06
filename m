From: "CallMeEchoCodes" <CallMeEchoCodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: No EGL / GL configurations available across GPU terminals (Kitty, Ghostty, Alacritty) on Intel Broadwell
Date: Tue, 06 Oct 2026 22:33:08 +0000
Message-ID: <557626.c6026671547@nixpkgs.nixlore.dev>
In-Reply-To: <557626@nixpkgs.nixlore.dev>
References: <557626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557626#issuecomment-6026671547
X-GitHub-Login: CallMeEchoCodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also got this issue with Vicinae and older versions of Minecraft. GPU is a Radeon RX 6600. The issue happens with both OpenGL and Vulkan so seems to be a general graphics driver issue. OpenGL tells me it failed to create a context, Vulkan says there aren't any devices.
