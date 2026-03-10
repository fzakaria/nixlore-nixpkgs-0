From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qman: init at 1.5.1
Date: Tue, 10 Mar 2026 21:47:18 +0000
Message-ID: <434438.c4034675780@nixpkgs.nixlore.dev>
In-Reply-To: <434438@nixpkgs.nixlore.dev>
References: <434438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434438#issuecomment-4034675780
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't believe it was ever necessary? AFAICT qman invokes all these tools via configured paths, defaulting to absolute paths. Certainly it seems to work fine for me without it.

It fails in a pure shell:

```
$ nix-shell --pure -A qman
$ ./result/bin/qman
'apropos .' failed; did you run mandb/makewhatis?
```

Should we add it back or is there another way to do this?
