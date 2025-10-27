From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kaleido: remove sbcl dependency (!!!)
Date: Mon, 27 Oct 2025 18:24:05 +0000
Message-ID: <454818.c3452709713@nixpkgs.nixlore.dev>
In-Reply-To: <454818@nixpkgs.nixlore.dev>
References: <454818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454818#issuecomment-3452709713
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Heads up: if you want to submit a minimal PR that just removes cl-dejavu from buildInputs and line 86 commented out with an additional comment stating it was removed for sbcl reasons (or update this PR with the reduced scope), I'm 90% sure that was a mistake during packaging can be safely removed, and I'd be happy to approve it as I continue to work on https://github.com/NixOS/nixpkgs/pull/455432 / chromium packaging for darwin.

@Pandapip1 Good idea, I've done that here: #456267

I think someone else will need to pick this PR up, as I don't have convenient access to a Linux box.
