From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kaleido: remove sbcl dependency (!!!)
Date: Mon, 27 Oct 2025 07:52:55 +0000
Message-ID: <454818.c3449932940@nixpkgs.nixlore.dev>
In-Reply-To: <454818@nixpkgs.nixlore.dev>
References: <454818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454818#issuecomment-3449932940
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads up: if you want to submit a minimal PR that _just_ removes `cl-dejavu` from `buildInputs` and line 86 commented out with an additional comment stating it was removed for sbcl reasons (or update this PR with the reduced scope), I'm 90% sure that was a mistake during packaging can be safely removed, and I'd be happy to approve it as I continue to work on https://github.com/NixOS/nixpkgs/pull/455432 / chromium packaging for darwin.
