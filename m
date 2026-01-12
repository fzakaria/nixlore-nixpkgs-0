From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: apply patch for CVE-2026-22693
Date: Mon, 12 Jan 2026 08:46:01 +0000
Message-ID: <479165.c3737436779@nixpkgs.nixlore.dev>
In-Reply-To: <479165@nixpkgs.nixlore.dev>
References: <479165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479165#issuecomment-3737436779
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat, this still has to be reviewed? `gtk3` and `gtk4` are fine at least. But I'm still working on verifying that the reproduction tests will not pass with the patch on our derivation anymore.
