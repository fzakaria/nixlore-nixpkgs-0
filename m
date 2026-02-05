From: "omarjatoi" <omarjatoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Claude Code has a Command Injection in find Command Bypasses User Approval Prompt
Date: Thu, 05 Feb 2026 16:40:01 +0000
Message-ID: <487316.c3854836957@nixpkgs.nixlore.dev>
In-Reply-To: <487316@nixpkgs.nixlore.dev>
References: <487316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487316#issuecomment-3854836957
X-GitHub-Login: omarjatoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened https://github.com/NixOS/nixpkgs/pull/487336 to backport `2.1.25` to `release-25.11`, which should resolve this CVE.
