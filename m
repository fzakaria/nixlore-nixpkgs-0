From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocq-core: update repo, build coq-core and coqide-server
Date: Fri, 03 Jul 2026 08:14:23 +0000
Message-ID: <537939.r4624098533@nixpkgs.nixlore.dev>
In-Reply-To: <537939@nixpkgs.nixlore.dev>
References: <537939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537939#pullrequestreview-4624098533
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Don't build `coq-core` as part of the `rocq-core` package (as we don't want `rocq-core` to be polluted by the compat binaries). This is already provided by `coq`, but things would improve if we could extract `coq-core` as a separate package. For `coqide-server`, I don't care as much if it is separated or not.

You may also be interested to read about our current plans/ongoing work to improve the situation of the Rocq packaging in Nixpkgs: #537813.
