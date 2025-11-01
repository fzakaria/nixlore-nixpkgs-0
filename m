From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bison: force tests to run serially on FreeBSD
Date: Sat, 01 Nov 2025 01:55:07 +0000
Message-ID: <457368.c3475420826@nixpkgs.nixlore.dev>
In-Reply-To: <457368@nixpkgs.nixlore.dev>
References: <457368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457368#issuecomment-3475420826
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are some of the tests which are failing when run in parallel, for reference:

```
  8: Yacc's %type                                    FAILED (input.at:253)
 18: EOF redeclared                                  FAILED (input.at:843)
 24: Useless printers or destructors                 FAILED (input.at:1085)
  7: Yacc warnings                                   FAILED (input.at:216)
172: Build relations                                 FAILED (sets.at:286)
```
