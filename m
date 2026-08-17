From: "ginkogruen" <ginkogruen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cook-cli: re-add server
Date: Mon, 17 Aug 2026 17:31:22 +0000
Message-ID: <552347.c5318210546@nixpkgs.nixlore.dev>
In-Reply-To: <552347@nixpkgs.nixlore.dev>
References: <552347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552347#issuecomment-5318210546
X-GitHub-Login: ginkogruen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In another PR, would you accept the change if it was applied to `longDescription` ?

Currently I would be opposed to that as well. The main thing that is missing for me is a reasoning why having this _dynamic_ description is needed or what having it would enable.
And then why that would be worth the extra step up in complexity (`let ... in` and logic for printing the string).
This is what I mean with overengineered. Yeah you could do this but should you?
