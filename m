From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] flameshot: 13.3.0 -> 14.0.0
Date: Wed, 22 Jul 2026 08:08:15 +0000
Message-ID: <544465.r4752343535@nixpkgs.nixlore.dev>
In-Reply-To: <544465@nixpkgs.nixlore.dev>
References: <544465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544465#pullrequestreview-4752343535
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hmm, I'm not sure we should backport this

Is there a way to cherry-pick the commit fixing the vulnerability?

The vulnerability doesn't seem very severe to me tho, I do not think it would be unreasonable to leave it unpatched on stable if fixing it involves a breaking change.
