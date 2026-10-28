From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/fix-maintainers.pl: replace perl script with python impl
Date: Wed, 28 Oct 2026 13:49:28 +0000
Message-ID: <579979.r5683696981@nixpkgs.nixlore.dev>
In-Reply-To: <579979@nixpkgs.nixlore.dev>
References: <579979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579979#pullrequestreview-5683696981
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Had a quick look at the script, and I'm not particularly impressed. Six levels of nesting raise some questions for me, and I think the script could be substantially improved. I'm supportive of the rewrite, but I think this needs a cleanup pass before we consider merging it. 

GitHub also state that they are supporting up to 100 concurrent request, and I tried with 64 workers, making the script execute under 3 seconds, so that number can be bumped easily.
