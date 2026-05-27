From: "caverav" <caverav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: route warnings through handleEvalIssue
Date: Wed, 27 May 2026 08:34:03 +0000
Message-ID: <523892.c4552852113@nixpkgs.nixlore.dev>
In-Reply-To: <523892@nixpkgs.nixlore.dev>
References: <523892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523892#issuecomment-4552852113
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

side note: `reason = "problem"` on the warning record isn't read anywhere (or I didn't find it), the warning path never branched on it the way the error path does, happy to delete it if you'd prefer
