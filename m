From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet10: not possible to run dotnet9 projects (can't find net core app 9)
Date: Thu, 09 Apr 2026 19:21:41 +0000
Message-ID: <464575.c4216936688@nixpkgs.nixlore.dev>
In-Reply-To: <464575@nixpkgs.nixlore.dev>
References: <464575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464575#issuecomment-4216936688
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JamieMagee your fix solves the remaining problems I had (running DotNet tools on multi targeted library projects).

DotNet test, efcore entity class generation, swagger, all run fine so I've finally been able to transition my dayjob codebase to .NET10.

So huge thanks for that. I'm wondering why you say it's not ideal though... Could you elaborate?
