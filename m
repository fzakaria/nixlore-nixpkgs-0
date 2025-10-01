From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_libre: remove
Date: Wed, 01 Oct 2025 11:06:32 +0000
Message-ID: <447671.c3355823083@nixpkgs.nixlore.dev>
In-Reply-To: <447671@nixpkgs.nixlore.dev>
References: <447671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447671#issuecomment-3355823083
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, this is one of the kernels that's breaking easily because it's tied to the mainline version (as opposed to hardened for instance). This means this can break with any update and we'd have to do additional testing that we just don't because of a lack of interest (we even discussed about whether to add a "run the vm-tests" to the "submitting changes" in #444973)

Also, this is not the first time people stood up to fix it, but so far nothing sustainable came out of this, so I'm skeptical.

Finally, all that effort for a kernel that does less?
