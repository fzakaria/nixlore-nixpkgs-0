From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.DBDCSV: fix build, 0.60 -> 0.62
Date: Sun, 14 Jun 2026 15:08:34 +0000
Message-ID: <531173.r4493101225@nixpkgs.nixlore.dev>
In-Reply-To: <531173@nixpkgs.nixlore.dev>
References: <531173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531173#pullrequestreview-4493101225
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The change itself lgtm, I would recommend to use `fetchpatch2` for the patch file. This way we don't have to inline the patch file and attribution/origin is also made more transparently. (Please also see the relevant section in [the contribution guide](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#patches))
