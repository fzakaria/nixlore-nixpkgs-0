From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-manual: ensure kernel-doc.py and split-man.pl are executable for patchShebangs
Date: Tue, 05 Aug 2025 13:09:32 +0000
Message-ID: <430879.c3155152136@nixpkgs.nixlore.dev>
In-Reply-To: <430879@nixpkgs.nixlore.dev>
References: <430879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430879#issuecomment-3155152136
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Browsing through the commit history, it looks like `scripts/kernel-doc.py` did have an executable bit in the upstream repository from its inception: https://github.com/torvalds/linux/commit/094a4845789baade4df0ddccd5bd19a88af30b3f

I wonder where it might have been lost, but I haven’t checked any branches or release tarballs.
