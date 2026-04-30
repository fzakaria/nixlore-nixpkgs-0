From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hooks: take structural `cmakeEntries`
Date: Thu, 30 Apr 2026 18:25:37 +0000
Message-ID: <442017.c4355146262@nixpkgs.nixlore.dev>
In-Reply-To: <442017@nixpkgs.nixlore.dev>
References: <442017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442017#issuecomment-4355146262
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would be good to see a package that also exercises stringy `cmakeEntries` attributes as a sort of test.

I'm replacing the `libsolv` example with `libchdr`, as the latter
- uses both boolean and string CMake entries
- has much fewer dependencies
- builds on all platforms
- has an active maintainer
