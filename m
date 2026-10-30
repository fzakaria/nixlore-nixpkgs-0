From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3: patch bundled pip
Date: Fri, 30 Oct 2026 09:11:15 +0000
Message-ID: <580722.c6519185056@nixpkgs.nixlore.dev>
In-Reply-To: <580722@nixpkgs.nixlore.dev>
References: <580722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580722#issuecomment-6519185056
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since there is no system ca store in the build environment some tests failed. I fixed those I found.

There are probably, other packages that will fail tests, because they now need cacert, but I can probably not test every package.
