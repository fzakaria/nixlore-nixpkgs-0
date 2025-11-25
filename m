From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.withPackages: python wrapper doesn't load generated env on x86_64-linux (emulated on darwin with rosetta)
Date: Tue, 25 Nov 2025 14:30:08 +0000
Message-ID: <461884.c3575932353@nixpkgs.nixlore.dev>
In-Reply-To: <461884@nixpkgs.nixlore.dev>
References: <461884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461884#issuecomment-3575932353
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Necoro you misunderstood. If `a != b`, then `x != a || x != b` is always trivially true. That `||` should be a `&&` most likely.

Though that's an unrelated bug since we're not using pypy here.
