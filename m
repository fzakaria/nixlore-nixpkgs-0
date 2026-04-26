From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxKernel.kernels.linux_rt_{5_10, 5_15, 6_1, 6_6): drop; linuxKernel.kernels.linux_rt_{6_12, latest}: init; linuxKernel.kernels.linux_rt_latest: 6.6 -> 6.12
Date: Sun, 26 Apr 2026 21:41:05 +0000
Message-ID: <471091.c4323063907@nixpkgs.nixlore.dev>
In-Reply-To: <471091@nixpkgs.nixlore.dev>
References: <471091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471091#issuecomment-4323063907
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anecdotally: using preempt_rt and ananicy-cpp has fixed basically all my audio stutters except when the system is under extreme load (like, multiple compile jobs running each trying to run on all threads). ananicy-cpp alone improved but did not fix audio stuttering.

For the time being, I am unlikely to have the time to update this PR. If someone would like to fork my patches, they should feel welcome to do so.
