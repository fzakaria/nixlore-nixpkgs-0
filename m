From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libldac-dec: fix decoder initialization failure
Date: Fri, 03 Apr 2026 04:37:03 +0000
Message-ID: <502690.c4181837886@nixpkgs.nixlore.dev>
In-Reply-To: <502690@nixpkgs.nixlore.dev>
References: <502690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502690#issuecomment-4181837886
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Guix and fedora are using https://github.com/EHfive/ldacBT/tree/v2.0.2.3 to build the AOSP source. I guess that's another option.~

~It's a trivial cmake project https://codeberg.org/guix/guix/src/3ca03da676666dd21911bf7632ecd628b297630b/gnu/packages/audio.scm#L6420~

Scratch that, we're using that as well on top of libldac-dec.

 Do we know why we're adding both of these libs? Fedora and Guix seem to only rely on ldacBT.
