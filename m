From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.70.0 -> 1.71.0
Date: Thu, 10 Dec 2026 01:30:11 +0000
Message-ID: <582298.r6272276510@nixpkgs.nixlore.dev>
In-Reply-To: <582298@nixpkgs.nixlore.dev>
References: <582298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582298#pullrequestreview-6272276510
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

changelog looks fine, and we don't see any obvious breaking changes or anything of the sort in diff; mainly just additions and doc updates in headers. built `nghttp2` on all three major platforms. `curl` and `unbound` `withDoH` build fine on x86_64-linux.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
