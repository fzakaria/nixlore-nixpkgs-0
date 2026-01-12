From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: apply patch for CVE-2026-22693
Date: Mon, 12 Jan 2026 08:53:10 +0000
Message-ID: <479165.c3737460389@nixpkgs.nixlore.dev>
In-Reply-To: <479165@nixpkgs.nixlore.dev>
References: <479165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479165#issuecomment-3737460389
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feel free to test.  It doesn't look, at a glance.  Upstream has merged it, and I'd say it's just replacing a segfault by returning nullptr... so I doubt it could make anything worse.
