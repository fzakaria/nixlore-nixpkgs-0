From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] vcv-rack: fix missing text, fix empty version
Date: Sun, 05 Jul 2026 04:57:56 +0000
Message-ID: <538572.c4884894622@nixpkgs.nixlore.dev>
In-Reply-To: <538572@nixpkgs.nixlore.dev>
References: <538572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538572#issuecomment-4884894622
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually it seems to run just fine without https://github.com/NixOS/nixpkgs/commit/c4ef94ce28e2ccedede96238a697c592afead51c. The segfault must have been related to some change on unstable.
