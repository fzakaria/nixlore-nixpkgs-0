From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ciscoPacketTracer{7,8}: force xorg display mode
Date: Fri, 17 Oct 2025 08:09:06 +0000
Message-ID: <452755.r3348791016@nixpkgs.nixlore.dev>
In-Reply-To: <452755@nixpkgs.nixlore.dev>
References: <452755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452755#pullrequestreview-3348791016
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fix, I made a VM with sway, reproduced the issue and confirmed this PR fixed it.

`ciscoPacketTracer8` requires `wayland` as a build input, do you think it could work on Wayland natively? I'm still mainly on X11 and don't know much about Wayland, but I imagine it needs to be passed somewhere else too.
