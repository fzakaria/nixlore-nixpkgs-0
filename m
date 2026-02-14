From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: yabridge
Date: Sat, 14 Feb 2026 16:15:34 +0000
Message-ID: <490049.c3902118507@nixpkgs.nixlore.dev>
In-Reply-To: <490049@nixpkgs.nixlore.dev>
References: <490049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490049#issuecomment-3902118507
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some context:

- https://github.com/robbert-vdh/yabridge/issues/437#issuecomment-2994361394
- https://bugs.winehq.org/show_bug.cgi?id=58377#c1

Looks like we need to disable bitbridge because we can't compile any 32-bit Unix libraries with Wine in the new WoW64 mode anymore. Then we can probably also ditch `multiStdenv` for the same reason.
