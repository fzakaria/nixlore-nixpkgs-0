From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trilinos: 12.12.1 -> 16.1.0
Date: Mon, 27 Oct 2025 09:50:35 +0000
Message-ID: <455656.c3450401312@nixpkgs.nixlore.dev>
In-Reply-To: <455656@nixpkgs.nixlore.dev>
References: <455656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455656#issuecomment-3450401312
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will try before 25.11 release. This pr LGTM as a fixup, for now, the main block is downstream xyce (we should use cmake to build xyce too).

To clarify:

In fact, i agree with updating/unpin trilinos, but we should not break xyce.

If cant, either use a simple cmake minimual version substitution or mark trilinos broken. 

The best solution is to switch xyce build system to cmake, so xyce can find  trilinos components. However, we should not enforce that on the maintainer.
