From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] ci/github-script/reviewers: revoke stale review requests
Date: Mon, 18 May 2026 21:30:49 +0000
Message-ID: <521360.c4482413733@nixpkgs.nixlore.dev>
In-Reply-To: <521360@nixpkgs.nixlore.dev>
References: <521360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521360#issuecomment-4482413733
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I prefer the separate app identity: it's consistent with our splitting up other functions into their own GitHub App, and it avoids the lookup of the original PR?
