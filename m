From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Fri, 27 Feb 2026 04:53:14 +0000
Message-ID: <494583.c3970767876@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-3970767876
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are throwing a lot of

```text
ceph-mgr[5818]: ImportError: PyO3 modules do not yet support subinterpreters, see https://github.com/PyO3/pyo3/issues/576
```

And at this point I absolutely do not know whether 20.2.0 actually includes all the funky shenanigans written prior to its release to make stuff work regardless.
Again this only affects anyone who is running things like the dashboard and other modules using.… *bcrypt* I think it was.
However given Tentacle also includes OAuth2 support now I can imagine there to be more interdependent stuff now.
