From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: remove nested src directories
Date: Sat, 21 Feb 2026 20:23:54 +0000
Message-ID: <490861.r3835937788@nixpkgs.nixlore.dev>
In-Reply-To: <490861@nixpkgs.nixlore.dev>
References: <490861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490861#pullrequestreview-3835937788
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Huh, I thought `filterSource` had the same problem with chroot stores / the installer tests that filesets had; but given that the commit introducing the use of `filterSource` was written to fix the problem with the installer tests, I guess that's wrong and `filterSource` is actually fine: f6652684cc6f7f193d297cd444e0995fbd0372e3

Reviewed-by: ElvishJerricco <ElvishJerricco@users.noreply.github.com>
