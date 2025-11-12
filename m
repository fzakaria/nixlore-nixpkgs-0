From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alpaca: 8.2.2 -> 8.3.1
Date: Wed, 12 Nov 2025 19:05:03 +0000
Message-ID: <460830.r3455008876@nixpkgs.nixlore.dev>
In-Reply-To: <460830@nixpkgs.nixlore.dev>
References: <460830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460830#pullrequestreview-3455008876
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hello,

Thanks for the PR!

I noticed that you’ve already submitted the fix upstream (https://github.com/Jeffser/Alpaca/pull/1043). In that case, there’s no need to add the patch directly to the repository — we can simply reference it using `fetchpatch` to avoid unnecessarily bloating the Git repository.
