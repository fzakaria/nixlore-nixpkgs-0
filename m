From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet10: not possible to run dotnet9 projects (can't find net core app 9)
Date: Thu, 09 Apr 2026 20:55:53 +0000
Message-ID: <464575.c4217421436@nixpkgs.nixlore.dev>
In-Reply-To: <464575@nixpkgs.nixlore.dev>
References: <464575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464575#issuecomment-4217421436
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm wondering why you say it's not ideal though... Could you elaborate?

@gaelj I didn't like the solution in #499131 because it bloats the size of the closure.

> [@JamieMagee](https://github.com/JamieMagee) what about cherry-picking [dotnet/sdk#53405](https://github.com/dotnet/sdk/pull/53405) while we're waiting for upstream? I'll give that a try locally.

Yeah, you're welcome to try. It works, I just thought you wouldn't be keen to adopt a patch the upstream had rejected.
