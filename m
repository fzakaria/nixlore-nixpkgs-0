From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [OBSOLETE] docutils: fix source not fetchable from the UK
Date: Sun, 28 Sep 2025 10:36:32 +0000
Message-ID: <446852.c3342835736@nixpkgs.nixlore.dev>
In-Reply-To: <446852@nixpkgs.nixlore.dev>
References: <446852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446852#issuecomment-3342835736
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the version of `PIL` shipped with nixpkgs at the moment (11.2.1) reverts back to the old behaviour of not reporting the absolute path, but the `docutils` tests expect an absolute path and `test/test_writers/test_html5_polyglot_parts.py` fails.
