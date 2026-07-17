From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] minikube: fix darwin build; fix use of qemu driver; add withVfkit option, minor clean-up
Date: Fri, 17 Jul 2026 18:46:07 +0000
Message-ID: <540846.c5006475234@nixpkgs.nixlore.dev>
In-Reply-To: <540846@nixpkgs.nixlore.dev>
References: <540846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540846#issuecomment-5006475234
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built and tested this on aarch64-darwin (macOS 26) with `{ withQemu = true; withVfkit = true; }`. Both `--driver=qemu2` and `--driver=vfkit` start up fine and the correct paths are in the wrapper for both. I also checked shell completions just to make sure they still installed correctly and they do. Let me know if there's anything else you'd like me to test out but hopefully that's helpful!
