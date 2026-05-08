From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libfyaml: fixed building issues
Date: Fri, 08 May 2026 05:32:50 +0000
Message-ID: <515614.c4403647132@nixpkgs.nixlore.dev>
In-Reply-To: <515614@nixpkgs.nixlore.dev>
References: <515614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515614#issuecomment-4403647132
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I see that the patch I was mentioning is already included, but you changed its hash. This causes hash mismatch for me. If this was not done by mistake, I'd suggest adding `?full_index=1` to all patch URLs, as discussed in #257446.

If the `postInstall` hack is no longer needed, the darwin problem was probably fixed by the added "C11 atomics" patch. Can you verify that by removing the "C11 atomics" patch, you get the problem back?
