From: "voidlily" <voidlily@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ronn, rubyPackages.nokogiri
Date: Mon, 20 Oct 2025 20:41:23 +0000
Message-ID: <450033.c3423650624@nixpkgs.nixlore.dev>
In-Reply-To: <450033@nixpkgs.nixlore.dev>
References: <450033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450033#issuecomment-3423650624
X-GitHub-Login: voidlily
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is actually fixed, #449620 only fixed it for the `sonic` package, while this issue reports the same build failure in other ruby packages including `flock` and `ronn`

I personally also observed this in the `delta` package with the same build failure.

Edit: my bad, I saw the wrong link, #449970 should fix it for ruby but probably hasn't landed in unstable yet
