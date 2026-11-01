From: "archer-65" <archer-65@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs31-macport: init
Date: Sun, 01 Nov 2026 20:56:30 +0000
Message-ID: <560007.c6563770705@nixpkgs.nixlore.dev>
In-Reply-To: <560007@nixpkgs.nixlore.dev>
References: <560007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560007#issuecomment-6563770705
X-GitHub-Login: archer-65
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, just to give a quick update: I didn't forget about this PR. The maintainer let me know in the issue I opened to request a tag for the Emacs 31 branch about fixes for the menus and live resizing. I personally verified if they work, and they do, we are waiting for a few more to test them. IIRC the fixes are for macOS 27, not specifically for Emacs 31, so we could port them here as patches for Emacs 30. Not sure if it's worth since we will probably drop Emacs 30 completely after merging this. 

In the meanwhile @jian-lin, I asked about getting the CVE patch in the Emacs 31 branch, otherwise I will add the patch to the derivation once we have the tag.
