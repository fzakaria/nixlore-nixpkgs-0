From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helvum: drop
Date: Sun, 08 Mar 2026 16:16:21 +0000
Message-ID: <493796.c4019382787@nixpkgs.nixlore.dev>
In-Reply-To: <493796@nixpkgs.nixlore.dev>
References: <493796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493796#issuecomment-4019382787
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can, but it can also mean that dumb scanners are used. Please take a read in this issue from gosu https://github.com/tianon/gosu/issues/104 which very often has to fight with this and I must agree with the maintainer, uses a lot of time for very questionable benefit.

This is just as a general note. helvum is unmaintained which is admitted by upstream but just because some dependency has some low CVE does not mean anything is unmaintained or vulnerable. I have to fight with this on the weekly at my day job and using tools like govulncheck makes the churn from infinite to doable. Not sure if rust has something similar but if it has we absolute should run that on the upstream source code and down rank any CVE to LOW or not applicable.
