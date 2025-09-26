From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openjdk25: init at 25+36
Date: Fri, 26 Sep 2025 15:07:03 +0000
Message-ID: <446346.c3339095468@nixpkgs.nixlore.dev>
In-Reply-To: <446346@nixpkgs.nixlore.dev>
References: <446346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446346#issuecomment-3339095468
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was also surprised to find that `jre25_minimal` was built on `aarch64-darwin`.

```
$ ./result/bin/java --version
openjdk 25 2025-09-16 LTS
OpenJDK Runtime Environment Zulu25.28+85-CA (build 25+36-LTS)
OpenJDK 64-Bit Server VM Zulu25.28+85-CA (build 25+36-LTS, mixed mode)
```

So it is Zulu, but for some reason only `jre25_minimal` is rebuilt by `nixpkgs-review`.
