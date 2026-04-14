From: "anadon" <anadon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: bootctl --root --install-source=image still dereferences NixOS /nix/store path inside foreign image roots
Date: Tue, 14 Apr 2026 19:50:58 +0000
Message-ID: <510074.c4246702932@nixpkgs.nixlore.dev>
In-Reply-To: <510074@nixpkgs.nixlore.dev>
References: <510074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510074#issuecomment-4246702932
X-GitHub-Login: anadon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a part of a series of bug reports related to a tool I'm building, [depauditd](https://gitlab.com/anadon/depauditd).  Reports will be cross-linked after all submissions, and have [related files here](https://gitlab.com/anadon/depauditd/-/tree/main/docs/upstream-reports?ref_type=heads) at commit `b27c12551a915616ac6e2c4a17bd2c8f75e37d6d3d6417bb4f065869fac35811`.  Reports are LLM generated and have been reviewed by me before submission.

## Is there an existing issue for this?

Yes, searched — no direct match.  Loosely related: [#169693](https://github.com/NixOS/nixpkgs/issues/169693), [#223579](https://github.com/NixOS/nixpkgs/issues/223579), [#331170](https://github.com/NixOS/nixpkgs/issues/331170) (all nixos-rebuild-side systemd-boot failures, not this case).
