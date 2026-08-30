From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] calibre: 9.13.0 -> 9.14.0
Date: Sun, 30 Aug 2026 06:58:58 +0000
Message-ID: <557878.r5060170434@nixpkgs.nixlore.dev>
In-Reply-To: <557878@nixpkgs.nixlore.dev>
References: <557878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557878#pullrequestreview-5060170434
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

All packages build successfully, however testing this uncovered a flaky test, `test_file_removal` under `calibre/ebooks/oeb/polish/tests/container.py`. I want to investigate more before disabling the test, especially since it's an uncommon failure, so I'll approve this for now without disabling the flaky test.

Reviewed-by: sempiternal-aurora <sempiternal-aurora@users.noreply.github.com>
