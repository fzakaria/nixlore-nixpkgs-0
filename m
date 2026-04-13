From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for NixOS tests breakage after Dovecot 2.4/config changes
Date: Mon, 13 Apr 2026 13:03:40 +0000
Message-ID: <509564.c4236576717@nixpkgs.nixlore.dev>
In-Reply-To: <509564@nixpkgs.nixlore.dev>
References: <509564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509564#issuecomment-4236576717
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently you can't link PRs to issues like you can with sub-issues, so I'll just post these in separate comments.

#509558 -- Not strictly for NixOS tests, but a fix for all setups which don't use sieve/pigeonhole, which are broken out of the box right now without explicitly setting sieve_script_bin_path = null.
