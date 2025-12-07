From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snowflake-cli: 3.11.0 -> 3.13.1
Date: Sun, 07 Dec 2025 02:48:03 +0000
Message-ID: <445841.c3621520752@nixpkgs.nixlore.dev>
In-Reply-To: <445841@nixpkgs.nixlore.dev>
References: <445841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445841#issuecomment-3621520752
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe `pip` is actually used at runtime

So it should definitely not be in `build-system`.
I checked the upstream repo and can't find `import pip` or `from pip import`, so if you're sure it's used you could add it to the wrapper using `makeWrapperArgs`. But make sure to link to the code where it's being used.
