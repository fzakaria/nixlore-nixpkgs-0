From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metacubexd: 1.249.2 -> 1.271.0
Date: Fri, 14 Aug 2026 16:08:35 +0000
Message-ID: <530956.r4939112487@nixpkgs.nixlore.dev>
In-Reply-To: <530956@nixpkgs.nixlore.dev>
References: <530956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530956#pullrequestreview-4939112487
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86_64-linux with mihomo 1.19.29. Updating metacubexd from 1.249.2 to 1.271.0 fixes per-node latency tests for proxy-provider nodes, which previously always timed out despite the proxy working normally.

This appears to be a metacubexd/mihomo compatibility issue. LGTM.

Reviewed-by: wrvsrx <wrvsrx@users.noreply.github.com>
