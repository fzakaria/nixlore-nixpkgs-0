From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: fix build by reviving Firefox 140
Date: Fri, 02 Oct 2026 19:17:00 +0000
Message-ID: <569006.c5959686114@nixpkgs.nixlore.dev>
In-Reply-To: <569006@nixpkgs.nixlore.dev>
References: <569006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569006#issuecomment-5959686114
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure using the 11 beta release will fix this problem. Apart from shipping a random beta (that might then be part of the 26.11 release), we will have the same problem of minor version incompatibility just on the 153 branch. I would still argue for keeping an internal version of firefox for zotero(Ideally built by hydra)
