From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Package.duckduckgo-search: drop
Date: Mon, 20 Oct 2025 20:58:54 +0000
Message-ID: <453344.c3423697658@nixpkgs.nixlore.dev>
In-Reply-To: <453344@nixpkgs.nixlore.dev>
References: <453344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453344#issuecomment-3423697658
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bringing @dotlambda comment here, wouldn't it make sense to use `duckduckgo-search` as the package attribute rather than `ddgs`, since the later [is allocated on pyPI with by a different package](https://pypi.org/project/ddgs/) (which we may add one day?)
