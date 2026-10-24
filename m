From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoneminder: use cacert bundle instead of vendored CakePHP CA bundle
Date: Sat, 24 Oct 2026 09:09:08 +0000
Message-ID: <577804.c6382361827@nixpkgs.nixlore.dev>
In-Reply-To: <577804@nixpkgs.nixlore.dev>
References: <577804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577804#issuecomment-6382361827
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the `ca-bundle.crt` file with a test PHP file. Seems like PHP has no problem handling `-----BEGIN TRUSTED CERTIFICATE-----` section. So I think this PR looks good to me!

As for `ca-no-trust-rules-bundle.crt` vs. `ca-bundle.crt`: I don't have a preference here. In fact I don't even learn the difference until yesterdays. I don't really care about being faithful to upstream; I just want to make sure it will work.
