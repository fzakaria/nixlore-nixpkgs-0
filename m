From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsUnfree: init
Date: Wed, 01 Oct 2025 15:22:03 +0000
Message-ID: <435082.c3356944268@nixpkgs.nixlore.dev>
In-Reply-To: <435082@nixpkgs.nixlore.dev>
References: <435082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435082#issuecomment-3356944268
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why don't we prevent the use of variants in Nixpkgs? Wasn't that the whole point of adding variants?

At least one common place to refer to variants is `passthru.tests`, with the intent of making CIs "aware" of, well, the variants. Means we'd have to find a better place for them
