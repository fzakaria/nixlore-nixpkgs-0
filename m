From: "thegu5" <thegu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: epsonscan2
Date: Sun, 04 Jan 2026 11:48:01 +0000
Message-ID: <476824.c3708014085@nixpkgs.nixlore.dev>
In-Reply-To: <476824@nixpkgs.nixlore.dev>
References: <476824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476824#issuecomment-3708014085
X-GitHub-Login: thegu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant error message from the hydra log:
```
/build/source/src/ES2Command/Linux/../Src/Utils/ESAccessor.h:177:17: error: 'const class CESAccessor::CSetterFunc<_ValueType>' has no member named 'func'; did you mean 'm_func'? [-Wtemplate-body]
```
