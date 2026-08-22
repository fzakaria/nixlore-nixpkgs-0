From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.signxml: 4.5.1 -> 5.1.0; fixes for pyhanko, python-pskc
Date: Sat, 22 Aug 2026 19:16:39 +0000
Message-ID: <547907.c5382137678@nixpkgs.nixlore.dev>
In-Reply-To: <547907@nixpkgs.nixlore.dev>
References: <547907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547907#issuecomment-5382137678
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a Mac and the failure is:

```
OSError: One or more parameters passed to a function were not valid.
```

I first ignored that in pyhanko but then pyhanko-cli a bunch of tests (near half) failed with similar errors, so I marked it broken.
