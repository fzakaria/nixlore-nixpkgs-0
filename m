From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emscripten: 4.0.21 -> 4.0.22
Date: Sat, 27 Dec 2025 13:19:32 +0000
Message-ID: <474383.c3693973428@nixpkgs.nixlore.dev>
In-Reply-To: <474383@nixpkgs.nixlore.dev>
References: <474383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474383#issuecomment-3693973428
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

patchShebangs issue. Fixed that, tried to add a regression test so it surfaces even on mac. Also added some checks for the patches for good measure, and we'll see if this upgradeScript works at next release too...
