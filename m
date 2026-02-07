From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] requireFile: use lib.extendMkDerivation
Date: Sat, 07 Feb 2026 07:58:11 +0000
Message-ID: <487780.r3766576272@nixpkgs.nixlore.dev>
In-Reply-To: <487780@nixpkgs.nixlore.dev>
References: <487780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487780#pullrequestreview-3766576272
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`extendMkDerivation` defaults to pass all the arguments down to `constructDrv`, and we get to decide what to pass down with `excludeDrvArgNames` in either this PR or subsequent ones. (For example, `sha1` and `sha256` should most likely be excluded.)

If you would like to do it later after the reformatting caused by `lib.extendMkDerivation`, that is also okay.
