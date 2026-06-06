From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.11] docker_28: mark as vulnerable
Date: Sat, 06 Jun 2026 10:57:31 +0000
Message-ID: <523061.c4638306342@nixpkgs.nixlore.dev>
In-Reply-To: <523061@nixpkgs.nixlore.dev>
References: <523061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523061#issuecomment-4638306342
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the intended behavior. See https://github.com/NixOS/nixpkgs/pull/526879#issuecomment-4606815387, https://github.com/NixOS/nixpkgs/pull/523061#issuecomment-4524566320 for reasoning. You can still argue with me why it would be more correct to backport a update with breaking changes which is probably rarely used, but we won't know for sure in the end.
