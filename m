From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] openssh: default withLdns to false
Date: Thu, 19 Nov 2026 00:25:36 +0000
Message-ID: <578329.c6995746431@nixpkgs.nixlore.dev>
In-Reply-To: <578329@nixpkgs.nixlore.dev>
References: <578329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578329#issuecomment-6995746431
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Skyb0rg007 Thanks for addressing this. I just didn't see the security angle as there is no mention of security in the PR body nor does the PR have the security label, so I was wondering what prompted the backport. I can see now why it was, even if one could argue this security vulnerability is not relevant enough to worry about.

To be clear, I don't want this to be reverted, but I agree with @numinit that we might need to revise our policy for these critical packages in the future.
