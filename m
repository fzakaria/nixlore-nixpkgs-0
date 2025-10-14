From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows: move eval from push to queue
Date: Tue, 14 Oct 2025 13:13:07 +0000
Message-ID: <451926.c3401743144@nixpkgs.nixlore.dev>
In-Reply-To: <451926@nixpkgs.nixlore.dev>
References: <451926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451926#issuecomment-3401743144
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tangent question: as you do `uses: actions/checkout@someCommit`, can the same be done for `runs-on: ubuntu-24.04-arm`?
Since the arm runners are 'partners images' as described by github that are based on https://github.com/actions/runner-images/tags
