From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] equicord, equibop: updates
Date: Sat, 23 Aug 2025 14:55:06 +0000
Message-ID: <428217.c3217082385@nixpkgs.nixlore.dev>
In-Reply-To: <428217@nixpkgs.nixlore.dev>
References: <428217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428217#issuecomment-3217082385
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> equibop 2.1.6 has been released, can this be updated to that version?

I think it's fine in a follow up PR, `equibop` and `equicord` is so outdated on master, I don't think we should delay the merge further.

FYI latest `equicord` will need to change `pnpm_9` to `pnpm_10`, otherwise I think updates it's just a matter of bumping the version and hash. I'm happy to do the bumps after this.
