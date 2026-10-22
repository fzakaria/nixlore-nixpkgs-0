From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] h2o: use cacert bundle instead of vendored CA bundle
Date: Thu, 22 Oct 2026 02:46:06 +0000
Message-ID: <577128.c6331435336@nixpkgs.nixlore.dev>
In-Reply-To: <577128@nixpkgs.nixlore.dev>
References: <577128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577128#issuecomment-6331435336
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@irgolic this looks okay, but should we make it optional like `withVendoredCACert ? false`?
