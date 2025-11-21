From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 8.3.27 -> 8.3.28, 8.4.14 -> 8.4.15
Date: Fri, 21 Nov 2025 20:36:27 +0000
Message-ID: <463686.c3564518733@nixpkgs.nixlore.dev>
In-Reply-To: <463686@nixpkgs.nixlore.dev>
References: <463686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463686#issuecomment-3564518733
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this looks like a CI problem to me.

Yeah, it's not supposed to happen. But at least I know why the old bash code to handle reviewers had some code to lower-case all github handles before comparison (which ofc, I didn't bring over to the JavaScript part, yet :see_no_evil:): Your username on GitHub is `Ma27` and in `ci/OWNERS` it is `ma27`.
