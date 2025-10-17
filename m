From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] idris2: Move to by-name, clean-up, add `withPackages` helper, make unwrapped compiler
Date: Fri, 17 Oct 2025 16:17:04 +0000
Message-ID: <445120.r3351014193@nixpkgs.nixlore.dev>
In-Reply-To: <445120@nixpkgs.nixlore.dev>
References: <445120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445120#pullrequestreview-3351014193
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is in good shape. I just got done with some superficial testing on Darwin. There's a chance that some of the more in-the-weeds stuff is working slightly differently (like I did not test working on downstream projects with the LSP based on the new changes here), but I think we should merge this and handle bugs reported if they come up. Best I can tell, alls functional.

I've left this as "request changes" because I feel the requested documentation I mentioned in one of the comment threads is very worth having. Other than that, excited to get this merged.
