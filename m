From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/{check,lint}: prevent git timeouts
Date: Sun, 12 Jul 2026 00:05:40 +0000
Message-ID: <540887.c4949256618@nixpkgs.nixlore.dev>
In-Reply-To: <540887@nixpkgs.nixlore.dev>
References: <540887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540887#issuecomment-4949256618
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because it's a minute or two faster on that PR. Not quite sure why, as my understanding is that everything's single-threaded and ARM is generally slower than x86_64. My best theory is that it may have been swapping.
