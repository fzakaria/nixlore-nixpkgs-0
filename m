From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.botocore: use certifi for the CA bundle
Date: Wed, 21 Oct 2026 20:15:17 +0000
Message-ID: <576583.r5605653125@nixpkgs.nixlore.dev>
In-Reply-To: <576583@nixpkgs.nixlore.dev>
References: <576583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576583#pullrequestreview-5605653125
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Why would we not use what botocore does upstream, i.e., rely on certifi? See https://github.com/boto/botocore/blob/1.43.117/botocore/httpsession.py#L96.
Certifi was patched to honor `NIX_SSL_CERT_FILE` in https://github.com/NixOS/nixpkgs/pull/205127.
Feel free to add support for `SSL_CERT_FILE`.
