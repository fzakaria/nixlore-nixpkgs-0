From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thrift: 0.22.0 -> 0.24.0
Date: Mon, 28 Sep 2026 06:11:57 +0000
Message-ID: <514296.c5864472882@nixpkgs.nixlore.dev>
In-Reply-To: <514296@nixpkgs.nixlore.dev>
References: <514296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514296#issuecomment-5864472882
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`@K900` on chat:

> https://github.com/apache/thrift/blob/master/compiler/cpp/tests/catch/catch.hpp#L2104
> Their catch header is so ancient it doesn't know aarch64-darwin exists
> No idea how that built before

So I disabled the tests on darwin for now in 9d087851f0da, so that the ~1k jobs can progress, but I think it would be nice to do something better about this in future.
