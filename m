From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] man-pages: 6.16 -> 6.17, split outputs, add passthru test
Date: Sat, 28 Feb 2026 17:18:04 +0000
Message-ID: <490910.c3977449346@nixpkgs.nixlore.dev>
In-Reply-To: <490910@nixpkgs.nixlore.dev>
References: <490910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490910#issuecomment-3977449346
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback! Release note added. I agree about a "bin" output being clearer, so I added one, and enforced the "out" output being empty during the installCheckPhase.
