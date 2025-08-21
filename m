From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk: 21.0.7+6 -> jdk-21.0.8+9
Date: Thu, 21 Aug 2025 19:12:55 +0000
Message-ID: <432442.c3211784224@nixpkgs.nixlore.dev>
In-Reply-To: <432442@nixpkgs.nixlore.dev>
References: <432442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432442#issuecomment-3211784224
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This patch addresses a CVE from a few weeks ago, can it be merged?

From the CVE:

> Difficult to exploit vulnerability allows

> Note: This vulnerability applies to Java deployments, typically in clients running sandboxed Java Web Start applications or sandboxed Java applets, that load and run untrusted code

So probably doesn't affect too many Nixpkgs components if any at all.
