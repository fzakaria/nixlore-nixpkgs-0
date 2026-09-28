From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superfile: 1.3.3 -> 1.6.0
Date: Mon, 28 Sep 2026 19:29:34 +0000
Message-ID: <450661.r5343627321@nixpkgs.nixlore.dev>
In-Reply-To: <450661@nixpkgs.nixlore.dev>
References: <450661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450661#pullrequestreview-5343627321
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM! I'd usually suggest setting `enableParallelBuilding = true;` (which worked in my local tests on aarch64-linux and aarch64-darwin), but since upstream recommends against it, it's worth investigating further down the line. Disabling it for now is totally reasonable given the flaky tests.

Reviewed-by: iedame <iedame@users.noreply.github.com>
