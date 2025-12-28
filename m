From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: use tags instead of rev, remove unnecessary string interpolation
Date: Sun, 28 Dec 2025 23:42:30 +0000
Message-ID: <473846.c3695143189@nixpkgs.nixlore.dev>
In-Reply-To: <473846@nixpkgs.nixlore.dev>
References: <473846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473846#issuecomment-3695143189
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the automation for building all the drvs with changed srcs should work (probably...). I am running it on this PR -- there should be results posted whenever my computer finishes building all the (apparently 600ish according to my eval?) drvs with changed src or src-like attributes.  I think a lot of these sort of attributes are touched indirectly by this change
