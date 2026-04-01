From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.types: add types.option
Date: Wed, 01 Apr 2026 16:10:09 +0000
Message-ID: <499945.c4171183738@nixpkgs.nixlore.dev>
In-Reply-To: <499945@nixpkgs.nixlore.dev>
References: <499945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499945#issuecomment-4171183738
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:raised_eyebrow: With great power comes great responsibility!

Could you document this? And maybe add something that we generally prefer to avoid this type because it's a form of metaprogramming, making it harder to reason about a module.

(For context, not sure if that's applicable here, but I vehemently oppose the practice of "undocumenting" questionable features, which is subjective in the first place. If someone thinks it's questionable, that means they have something useful to say in the docs!)
