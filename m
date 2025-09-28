From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [OBSOLETE] docutils: fix source not fetchable from the UK
Date: Sun, 28 Sep 2025 10:15:17 +0000
Message-ID: <446852.c3342791261@nixpkgs.nixlore.dev>
In-Reply-To: <446852@nixpkgs.nixlore.dev>
References: <446852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446852#issuecomment-3342791261
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test failure seems to be a false positive related to relative path handling https://sourceforge.net/p/docutils/bugs/485/

Unfortunately it takes a while to rerun because all dependencies are tested as well, not just `docutils`
