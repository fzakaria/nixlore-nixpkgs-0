From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo4j: 5.26.1 -> 2025.10.1
Date: Tue, 23 Dec 2025 13:59:49 +0000
Message-ID: <469122.c3686738205@nixpkgs.nixlore.dev>
In-Reply-To: <469122@nixpkgs.nixlore.dev>
References: <469122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469122#issuecomment-3686738205
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the check on darwin need to pass before this PR gets approved or can someone with commit privileges commit the PR, skipping the darwin tests?

Darwin checks don't need to pass for it to be merged. Since we don't have enough darwin compute, they usually queue for a long time. Usually in a few minutes or at most an hour the important checks pass or fail.
