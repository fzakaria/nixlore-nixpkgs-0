From: "miklschmidt" <miklschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aarch64-darwin: dotnet-sdk 8.0.419 aborts in ICU during `dotnet --info` (breaks wrapped installCheck)
Date: Mon, 30 Mar 2026 11:28:11 +0000
Message-ID: <502224.c4154305854@nixpkgs.nixlore.dev>
In-Reply-To: <502224@nixpkgs.nixlore.dev>
References: <502224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502224#issuecomment-4154305854
X-GitHub-Login: miklschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're experiencing the same thing (macOS 26.4) with dotnet-sdk_10, both 103 and 201. Meanwhile, installing the SDK natively works fine, further hinting that the mixed ICU loading could be the culprit. Same package on macOS 26.3 works fine as well.
