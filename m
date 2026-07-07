From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-avahi-cname: init at 2.6.1
Date: Tue, 07 Jul 2026 16:28:32 +0000
Message-ID: <539077.c4906039218@nixpkgs.nixlore.dev>
In-Reply-To: <539077@nixpkgs.nixlore.dev>
References: <539077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539077#issuecomment-4906039218
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like a `__darwinAllowLocalNetworking` is needed

Strangely, I wasn't able to repro the failure. I went ahead and added it, let's see if you get any better results.

Did you try this with the sandbox relaxed or off? Hydra disables the sandbox for Darwin builds.
