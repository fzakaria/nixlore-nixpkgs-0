From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 29.4.1 -> 29.4.2
Date: Wed, 06 May 2026 09:05:40 +0000
Message-ID: <516104.c4386549282@nixpkgs.nixlore.dev>
In-Reply-To: <516104@nixpkgs.nixlore.dev>
References: <516104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516104#issuecomment-4386549282
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.docker.com/engine/release-notes/29/
> This release includes hardening for CVE-2026-31431.
> Block AF_ALG sockets and the socketcall(2) multiplexer in the default seccomp profile to prevent in-container privilege escalation via the kernel crypto API ("Copy Fail").
