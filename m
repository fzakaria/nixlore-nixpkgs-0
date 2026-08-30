From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.litellm: 1.97.0 -> 1.98.0
Date: Sun, 30 Aug 2026 12:22:16 +0000
Message-ID: <557939.c5468655737@nixpkgs.nixlore.dev>
In-Reply-To: <557939@nixpkgs.nixlore.dev>
References: <557939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557939#issuecomment-5468655737
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One tweak, move `boto3` into the core dependencies, needed since https://github.com/BerriAI/litellm/commit/19c914066ba7c0498cc5675feca7530980229d9a. Fix pushed
