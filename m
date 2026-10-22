From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] h2o: use cacert bundle instead of vendored CA bundle
Date: Thu, 22 Oct 2026 11:27:12 +0000
Message-ID: <577128.c6339605657@nixpkgs.nixlore.dev>
In-Reply-To: <577128@nixpkgs.nixlore.dev>
References: <577128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577128#issuecomment-6339605657
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should we make it optional like `withVendoredCACert ? false`?

We can! But seemingly none of the other fixes in https://github.com/NixOS/nixpkgs/issues/576541 are doing so, is there a particular reason you'd like to do it for this one?
