From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [26.05] dhcpcd: add security patches
Date: Mon, 30 Nov 2026 12:27:11 +0000
Message-ID: <594054.c7278457358@nixpkgs.nixlore.dev>
In-Reply-To: <594054@nixpkgs.nixlore.dev>
References: <594054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594054#issuecomment-7278457358
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Noi0103 thanks for the update.

Since the patches are merged, we should use fetchpatch instead of vendoring them. Also, for security patches, it's expected that the file names use a specific naming scheme, for security trackers like vulnix to be able to recognize them. See: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#submitting-security-fixes
