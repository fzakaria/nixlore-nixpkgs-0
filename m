From: "scottmckendry" <scottmckendry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: use a per-run temp root in test_tmpdir
Date: Fri, 27 Nov 2026 02:39:35 +0000
Message-ID: <588801.c7208320538@nixpkgs.nixlore.dev>
In-Reply-To: <588801@nixpkgs.nixlore.dev>
References: <588801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588801#issuecomment-7208320538
X-GitHub-Login: scottmckendry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

confirming that the issue reported in #539644 is still present in master, but only impacts non-sandboxed builds. 

I can also confirm that this patch via an overlay fixed the issue for me.
