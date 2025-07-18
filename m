From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Portable dependencies?
Date: Fri, 18 Jul 2025 15:34:09 +0000
Message-ID: <425977.c3089872448@nixpkgs.nixlore.dev>
In-Reply-To: <425977@nixpkgs.nixlore.dev>
References: <425977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425977#issuecomment-3089872448
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh right, as webtunnel-client is a dynamically linked executable, the same story applies.

If your config _requires_ IPv6, checking that IPv6 works in general (in case of Russia, www.ya.ru seems to be in the intersection of local, nominally neutral, large, and IPv6-enabled) is probably a troubleshooting step.
