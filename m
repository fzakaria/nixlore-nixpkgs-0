From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/knot-resolver: use structuredAttrs instead of passAsFile
Date: Wed, 16 Sep 2026 04:37:42 +0000
Message-ID: <563198.c5692113392@nixpkgs.nixlore.dev>
In-Reply-To: <563198@nixpkgs.nixlore.dev>
References: <563198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563198#issuecomment-5692113392
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**If** this doesn't break anything (e.g. large configs), why not.  I haven't tried it yet.

EDIT: though huge configs shouldn't really happen.  The large stuff should be separate, e.g. in RPZ files.
