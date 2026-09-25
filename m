From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zotero: crashes while indexing stored HTML attachments
Date: Fri, 25 Sep 2026 10:16:18 +0000
Message-ID: <561292.c5830741863@nixpkgs.nixlore.dev>
In-Reply-To: <561292@nixpkgs.nixlore.dev>
References: <561292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561292#issuecomment-5830741863
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting the bug here and upstream, and making the PR fixing it.

Regarding pinning the Firefox ESR version: While I can pin the major Firefox version (currently 140), I cannot easily pin a specific minor version and it conflicts with the spirit of nixpkgs. I leave the package as is, but if such problems occur more often (or also on earlier Zotero versions in nixpkgs stable), we have to change something.
