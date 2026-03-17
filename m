From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] triangle: init at 1.6 and octavePackages.femoctave: init at 2.1.8
Date: Tue, 17 Mar 2026 01:47:58 +0000
Message-ID: <499569.c4071782827@nixpkgs.nixlore.dev>
In-Reply-To: <499569@nixpkgs.nixlore.dev>
References: <499569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499569#issuecomment-4071782827
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks fine to me. But does `femoctave` actually work? It has no unit tests and I don't know its API so I couldn't tell you whether or not the package actually works.

```
Testing functions in package 'femoctave':

Integrated test scripts:
                                                                                  [ CPU    |  CLOCK ]

Fixed test scripts:

                                                        total time (CPU | CLOCK)  [   0.6s |    0.6s]
Summary:

  PASS                                0
  FAIL                                0

See the file /build/fntests.log for additional details.

182 (of 182) .m files have no tests.

Please help improve Octave by contributing tests for these files
(see the list in the file /build/fntests.log).
```
