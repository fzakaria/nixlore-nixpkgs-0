From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torcheval: skip failing tests
Date: Fri, 24 Oct 2025 19:16:39 +0000
Message-ID: <455334.c3444562965@nixpkgs.nixlore.dev>
In-Reply-To: <455334@nixpkgs.nixlore.dev>
References: <455334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455334#issuecomment-3444562965
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage honestly, I think we should skip all tests in this package. They're just crusty, take REALLY long, and don't see maintenance. Remember [meta-pytorch/torcheval#215](https://github.com/meta-pytorch/torcheval/issues/215)? 😄 Someday I'll likely just drop this and torchtnt-nightly

Fine by me. Nuked the tests.
