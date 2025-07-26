From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] depmod: add override option
Date: Sat, 26 Jul 2025 22:04:03 +0000
Message-ID: <426290.c3123436997@nixpkgs.nixlore.dev>
In-Reply-To: <426290@nixpkgs.nixlore.dev>
References: <426290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426290#issuecomment-3123436997
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is extreme amounts of overengineering to specifically address _one_ use case (unless there's something I'm missing), with badly maintained, vendor brained software. Do we really need this?

I'm also no fan of vendor brained software, but it doesn't seem too bad in terms of what's needed to support this, and I see other usecases for this as well. Think about hacking on a kernel module in a separate tree, and wanting to overshadow the existing one baked into your booted kernel.
