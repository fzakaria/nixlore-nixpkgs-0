From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] watt: init at 1.2.0
Date: Fri, 12 Jun 2026 12:24:50 +0000
Message-ID: <530895.r4485509463@nixpkgs.nixlore.dev>
In-Reply-To: <530895@nixpkgs.nixlore.dev>
References: <530895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530895#pullrequestreview-4485509463
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also feels like these attrs are quite clamps together making it harder to review, maybe you can separate them with a newline? (see adjacent packages, bc i also not sure how to describe it properly)

Also, maintainer init commit should comes before package init commit, this is not to break evals between commits.
