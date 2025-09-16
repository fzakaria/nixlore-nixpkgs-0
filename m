From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: NVIDIA version 570.181
Date: Tue, 16 Sep 2025 19:56:49 +0000
Message-ID: <440006.c3300157175@nixpkgs.nixlore.dev>
In-Reply-To: <440006@nixpkgs.nixlore.dev>
References: <440006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440006#issuecomment-3300157175
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanna say "nope" because errors here are mostly due to upstream not providing downloads, where expected, and their mirror triggering SSL/EOL sorts of errors.

And skimming the linked to issues it seems;

- #429624 -- `nvidia/nv-dmabuf.c:844:9: error: implicit declaration of function 'dma_buf_attachment_is_dynamic'`
- #438396 -- `nvidia/nv-bpmp.c:26:10` ... file not found

> I.E. those issues seem build related not download related.

...  Though I also wanna say "yep" because all three seem to stem from upstream Q/A being dubious x-)
