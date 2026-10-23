From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/test-driver: handle QEMU not connecting on initial startup better
Date: Fri, 23 Oct 2026 21:28:29 +0000
Message-ID: <577715.c6375091858@nixpkgs.nixlore.dev>
In-Reply-To: <577715@nixpkgs.nixlore.dev>
References: <577715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577715#issuecomment-6375091858
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw I have a local state that makes sure QEMU waits until each corresponding virtiofsd is fully started up by fixing the job control in the qemu-vm script.

Wil polish tomorrow and send a PR based on this one.
