From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: let `lib.makeScopeWithSplicing'` do its job
Date: Sun, 25 Jan 2026 10:16:43 +0000
Message-ID: <482863.r3703670857@nixpkgs.nixlore.dev>
In-Reply-To: <482863@nixpkgs.nixlore.dev>
References: <482863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482863#pullrequestreview-3703670857
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm it fixes the issue. However I am not familiar with the Python splicing to judge what the effects of removing the `inputs'` overriding entirely are, so someone else should look at that.
