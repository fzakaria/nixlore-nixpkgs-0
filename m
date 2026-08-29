From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crosvm: install seccomp policies and pre-compile per-device BPFs
Date: Sat, 29 Aug 2026 06:27:33 +0000
Message-ID: <517363.c5460812937@nixpkgs.nixlore.dev>
In-Reply-To: <517363@nixpkgs.nixlore.dev>
References: <517363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517363#issuecomment-5460812937
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing as obsolete: the reproduced MADV seccomp failure was fixed upstream in crosvm and current nixpkgs master includes that update. The remaining downstream policy patch should not be carried in nixpkgs.
