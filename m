From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] psc: init at 0.3.2
Date: Sun, 18 Jan 2026 18:16:23 +0000
Message-ID: <481141.c3765567160@nixpkgs.nixlore.dev>
In-Reply-To: <481141@nixpkgs.nixlore.dev>
References: <481141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481141#issuecomment-3765567160
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not really a packaging concern. It's how the program is implemented. Ideally it should declare the struct fields it's interested in, rather than relying on a kernel-specific vmlinux.h, and then we don't need to build it multiple times for different kernel versions.
