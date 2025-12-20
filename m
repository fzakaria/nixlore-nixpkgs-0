From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxKernel.kernels.linux_rt_{5_10, 5_15, 6_1, 6_6): drop; linuxKernel.kernels.linux_rt_{6_12, latest}: init; linuxKernel.kernels.linux_rt_latest: 6.6 -> 6.12
Date: Sat, 20 Dec 2025 16:51:25 +0000
Message-ID: <471091.c3677953530@nixpkgs.nixlore.dev>
In-Reply-To: <471091@nixpkgs.nixlore.dev>
References: <471091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471091#issuecomment-3677953530
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this actually so common to use that we should do that?

I'm currently using the RT kernel on all of my devices. It has noticeably improved responsiveness when paired with ananicy-cpp and CachyOS's ananicy rules. Although there could have been a regression between 6.6 and 6.17 that could have caused this change in responsiveness instead. I should test this at some point.

> under another attribute-set

Forgive me if I'm wrong but I thought I made sure to keep the RT kernel in the same attribute set as the normal one, just like the hardened kernel.
