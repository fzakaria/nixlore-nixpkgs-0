From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: isabelle
Date: Fri, 23 Oct 2026 22:58:49 +0000
Message-ID: <577820.c6376404914@nixpkgs.nixlore.dev>
In-Reply-To: <577820@nixpkgs.nixlore.dev>
References: <577820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577820#issuecomment-6376404914
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW Hydra was also complaining on x86_64 for Linux: https://hydra.nixos.org/job/nixpkgs/unstable/isabelle.x86_64-linux

Ah, I bet you that's the patchelf issues we were having. I'll test locally and add a patch if so.
