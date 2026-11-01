From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nebula: 1.11.2 -> 1.12.0
Date: Sun, 01 Nov 2026 18:41:06 +0000
Message-ID: <581734.c6562224964@nixpkgs.nixlore.dev>
In-Reply-To: <581734@nixpkgs.nixlore.dev>
References: <581734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581734#issuecomment-6562224964
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mhm, i once again stumbled about the following Assertion in the `nixosTests.nebula.connectivity` test:

```
AssertionError: UDP from allowAny to 192.168.1.1 was not received
```

but `aarch64-linux` went through

```
--------- Report for 'aarch64-linux' ---------
2 tests built:
nixosTests.nebula.reload nixosTests.nebula.connectivity

2 packages built:
nebula nebula-lighthouse-service
```

So probably just a flaky test ... :/
