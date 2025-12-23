From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets: make it easier to override builtin plugins
Date: Tue, 23 Dec 2025 09:25:49 +0000
Message-ID: <471166.r3607222801@nixpkgs.nixlore.dev>
In-Reply-To: <471166@nixpkgs.nixlore.dev>
References: <471166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471166#pullrequestreview-3607222801
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This approach is great. I have another nit request if you can please: Could you put the `passthru.tests` in 1 commit, and then fix `beets.passthru.tests.beets-with-new-builtin-plugin` in a 2nd commit? It'd be easier to see the fix more clearly. Also, in the 1st commit I'd put also a note in the big comment at the beginning of the file pointing out the examples in `passthru.tests`.
