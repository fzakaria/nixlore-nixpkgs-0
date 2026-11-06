From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype-cli: 0.4.0 -> 0.5.0
Date: Fri, 06 Nov 2026 07:59:28 +0000
Message-ID: <575774.r5797320832@nixpkgs.nixlore.dev>
In-Reply-To: <575774@nixpkgs.nixlore.dev>
References: <575774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575774#pullrequestreview-5797320832
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Not yet ready to be merged. A test needs to be disabled/fixed (hardcodes /bin/... paths).
>   anytype-cli> Running phase: checkPhase
  anytype-cli> ok         github.com/anyproto/anytype-cli/cmd/auth/apikey/create  0.022s
  anytype-cli> ok         github.com/anyproto/anytype-cli/cmd/auth/create 0.020s
  anytype-cli> ok         github.com/anyproto/anytype-cli/cmd/cmdutil     0.007s
  anytype-cli> --- FAIL: TestSecretOutputRejectsInheritedReadACL (0.00s)
  anytype-cli>     machine_darwin_test.go:20: add fixture ACL: fork/exec /bin/chmod: operation not permitted:
  anytype-cli> FAIL
  anytype-cli> FAIL       github.com/anyproto/anytype-cli/cmd/machine     0.586s
  anytype-cli> FAIL
