From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchmail: 6.6.7 -> 6.6.10
Date: Thu, 24 Sep 2026 05:15:21 +0000
Message-ID: <566181.c5808142910@nixpkgs.nixlore.dev>
In-Reply-To: <566181@nixpkgs.nixlore.dev>
References: <566181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566181#issuecomment-5808142910
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  fetchmail 6.6.8 updates the NEWS file (which you appear to be reading) and the fetchmail-SA-2026-01 security announcement.  There are no code changes since 6.6.7, but we need to prominently get the new documentation out.  fetchmail-SA-2026-01 has been assigned CVE Id CVE-2026-94184.

[According to upstream](https://sourceforge.net/projects/fetchmail/files/branch_6.6/). So no real security update.

I'd be in favour of removing this package since it's unmaintained.
