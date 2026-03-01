From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: noto-fonts-subset (affecting libreoffice)
Date: Sun, 01 Mar 2026 09:32:47 +0000
Message-ID: <495219.c3979576537@nixpkgs.nixlore.dev>
In-Reply-To: <495219@nixpkgs.nixlore.dev>
References: <495219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495219#issuecomment-3979576537
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@BlastboomStrice from the trace, it just affects the stirling-pdf module, not package; I think GitHub defaults (e.g. with Fixes: header) are to close on merge to the branch, not to wait for channel propagation.
