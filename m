From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Fri, 27 Mar 2026 15:37:11 +0000
Message-ID: <503858.c4143481174@nixpkgs.nixlore.dev>
In-Reply-To: <503858@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#issuecomment-4143481174
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ambroisie

> I'd like to see tests with strings that need escaping, both in JSON and the key-value generator.

That's exactly why I introduced the regression tests in a [previous PR](https://github.com/NixOS/nixpkgs/pull/495933). The idea was that the regression tests on `genJqSecretsReplacement` would automatically test `genSecretsReplacement` since it has a trivial implementation now. But it's true from this PR alone it's not obvious.

Thinking about long term maintenance, would you want instead for me to move all those tests to be applied on `genSecretsReplacement`?
