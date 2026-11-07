From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave, brave-origin: re-add
Date: Sat, 07 Nov 2026 16:11:46 +0000
Message-ID: <584534.c6709608679@nixpkgs.nixlore.dev>
In-Reply-To: <584534@nixpkgs.nixlore.dev>
References: <584534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584534#issuecomment-6709608679
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, yes, maybe `meta.sourceProvenance` is enough and apparently better aligned to current naming policy.
(Though i think it should get better visibility via tools like search.nixos.org. But that isn't something for brave maintainers to tackle.)

Since i can't say if there would be differences i'll leave that for others to decide. Although the current moment could be a good chance to tackle such a rename (via an warnAlias of course) ... :see_no_evil:
