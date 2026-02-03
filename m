From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arti: 1.7.0 -> 1.9.0
Date: Tue, 03 Feb 2026 01:28:06 +0000
Message-ID: <467316.c3838287691@nixpkgs.nixlore.dev>
In-Reply-To: <467316@nixpkgs.nixlore.dev>
References: <467316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467316#issuecomment-3838287691
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to tag this for backport. I don't believe there are any breaking changes for users of the binary (which is all we ship), and we should keep the stable channel up to date.

(And I don't *think* we can backport 2.0.0 directly since that *technically* has some breaking changes.)
