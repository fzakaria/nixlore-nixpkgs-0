From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] firefox_decrypt: 1.1.1 -> 1.1.3
Date: Mon, 23 Feb 2026 11:19:00 +0000
Message-ID: <493279.c3944168208@nixpkgs.nixlore.dev>
In-Reply-To: <493279@nixpkgs.nixlore.dev>
References: <493279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493279#issuecomment-3944168208
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool test-case @schnusch !

You also made me realise I did a bit of a oopsie with the last release and `version.t` is failing so the test-suite doesn't pass cleanly on the release.
I will be releasing 1.1.3 in the next minutes to fix that so if you also want to target this new version and include in the tests:

```
cd tests/
./run_all
```

That might add extra safety.
