From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets: remove deprecated names
Date: Fri, 10 Oct 2025 14:06:56 +0000
Message-ID: <450404.c3390345764@nixpkgs.nixlore.dev>
In-Reply-To: <450404@nixpkgs.nixlore.dev>
References: <450404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450404#issuecomment-3390345764
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we have a policy for this, but my personal preference is to not bother with release notes, because nobody reads them, and instead use `throw`'s, which are directly relevant to the people still using these functions (if any).
