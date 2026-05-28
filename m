From: "ndenissov" <ndenissov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmrig: 6.25.0 -> 6.26.0, make parametrizable
Date: Thu, 28 May 2026 04:24:18 +0000
Message-ID: <520348.c4560816768@nixpkgs.nixlore.dev>
In-Reply-To: <520348@nixpkgs.nixlore.dev>
References: <520348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520348#issuecomment-4560816768
X-GitHub-Login: ndenissov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kim0,
Done! Removed both `enableLibcpuid` and `enableSecureJit` as suggested.

Regarding the `withTls = false` build - rest assured, I actually tested it locally before making the initial commit, and it compiles and installs perfectly. I've also verified several other build configurations to ensure that toggling specific algorithms and features works as expected.

Thanks for your time!
