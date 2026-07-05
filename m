From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-render-docs: extend admonition support
Date: Sun, 05 Jul 2026 11:40:51 +0000
Message-ID: <538502.c4885901474@nixpkgs.nixlore.dev>
In-Reply-To: <538502@nixpkgs.nixlore.dev>
References: <538502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538502#issuecomment-4885901474
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks pretty good to me.
So iiuc, GFM admonition *parsing* support is added unconditionally. The flag only controls output.

> This also gives NixOS and Nixpkgs the option of adopting GFM alert syntax in the future if desired. Whether that policy should change is intentionally out-of-scope for this PR.

In practice this PR means that we stop "enforcing" the current standard and GFM usage will creep in.
I'm ok with that, because I support this change.
The point of using markdown is that it's supposedly easy. Let's make it so.

(If we didn't want easy, we could have switched to asciidoc, and if we didn't want inconsistencies we should have stuck with docbook. Those are not the directions taken, so we shouldn't half-ass our markdown adoption and *actually* make things easy.)
