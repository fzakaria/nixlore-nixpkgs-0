From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qemu: v11.0.0 breaks linux-builder under darwin
Date: Sun, 14 Jun 2026 18:32:53 +0000
Message-ID: <528299.c4702664198@nixpkgs.nixlore.dev>
In-Reply-To: <528299@nixpkgs.nixlore.dev>
References: <528299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528299#issuecomment-4702664198
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> More or less reproduced with upstream so reported there for investigation: [qemu-project/qemu#3533](https://gitlab.com/qemu-project/qemu/-/work_items/3533)

I applied the patch mentioned there and it doesn't seem to fix this assert: https://github.com/NixOS/nixpkgs/issues/528299#issuecomment-4640966196.
