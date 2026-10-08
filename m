From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: keep enough to rebuild images from `vmlinux`
Date: Thu, 08 Oct 2026 16:20:13 +0000
Message-ID: <571170.c6064251287@nixpkgs.nixlore.dev>
In-Reply-To: <571170@nixpkgs.nixlore.dev>
References: <571170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571170#issuecomment-6064251287
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, to be clear, only the `dev` output grows bigger, and that only gets substituted if the user is e.g. building a kernel module locally, or opting in to using the image rebuilder; the usual kernel `out` should be unaffected.
