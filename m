From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Mon, 08 Sep 2025 17:25:19 +0000
Message-ID: <431820.c3267241294@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-3267241294
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@greg-hellings I wrote down some advantages. Do you not see what I wrote? You can think those are bad advantages, and that they are not worth it — that's fine. But your comment above makes it sound like you didn't even read what I wrote — that you're still waiting for me to provide any rationale at all — not that you disagree with the argument I did in fact make. That's frustrating.

------

On a separate note, and I was talking to @alyssais about the quadratic time RPATH lookup problem on ELF systems, and she thought it might be good to have a single RPATH entry with symlinks. That would be very close to what is being proposed here. So we have another advantage — use the same/almost same symlink-based solution *everywhere* for dynamic linking, for proper O(n) perf and maximal consistency.
