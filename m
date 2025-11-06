From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zbar: patch out segfault from overoptimization on darwin
Date: Thu, 06 Nov 2025 07:33:06 +0000
Message-ID: <459044.c3495518936@nixpkgs.nixlore.dev>
In-Reply-To: <459044@nixpkgs.nixlore.dev>
References: <459044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459044#issuecomment-3495518936
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, this is a general cleanup, no? In the sense that this _should_ be ptrdiff_t semantically. Maybe we should just take it unconditionally (if only to make sure next Linux-tested bump does something reasonable with it)?
