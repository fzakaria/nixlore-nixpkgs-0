From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jj-run: init at 7
Date: Wed, 19 Nov 2025 21:12:35 +0000
Message-ID: <461371.c3554652664@nixpkgs.nixlore.dev>
In-Reply-To: <461371@nixpkgs.nixlore.dev>
References: <461371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461371#issuecomment-3554652664
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, they seem to rely on vibecoding a lot, though this was the implementation that actually worked for me.

If there is agreement on not letting this in for quality reasons, I would not fight that decission and use a local derivation only until the feature get implemented in `jj` officially.

Though then I would really prefer if there is more than a single voice raising their concerns. We have software in nixpkgs of similar or worse overal quality, written by real humans and often unmaintained by now.

The only reason why I would not fight about getting this in, is basically the fact, that it just implements a POC of functionality that is intended to land in JJ anyway.
