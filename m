From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: remove +1 footer
Date: Thu, 24 Jul 2025 14:14:03 +0000
Message-ID: <426306.c3113640725@nixpkgs.nixlore.dev>
In-Reply-To: <426306@nixpkgs.nixlore.dev>
References: <426306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426306#issuecomment-3113640725
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding whether to use the template or CI, most arguments against CI seem to be based on complexity and maintenance cost.

I'd argue we should give more weight to the CI team's opinion in this regard, as we are the ones who will be actively maintaining such CI workflows.

Therefore, I think we should aim to replace it with CI, but be ready to revert back to having it in the template if that causes any significant issues.
