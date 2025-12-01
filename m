From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.gensim: 4.3.3 -> 4.4.0, python3Packages.cltk: 1.5.0 -> 2.0.4
Date: Mon, 01 Dec 2025 14:07:36 +0000
Message-ID: <462893.c3596736532@nixpkgs.nixlore.dev>
In-Reply-To: <462893@nixpkgs.nixlore.dev>
References: <462893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462893#issuecomment-3596736532
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage `future` is not supported for Python313 thus `python3Packages.graspologic` is failing, should we disable `graspologic` for 313?

No need to explicitly disable it. The `future` eval error is propagated.
