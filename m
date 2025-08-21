From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lanraragi: 0.9.41 -> 0.9.50
Date: Thu, 21 Aug 2025 14:18:45 +0000
Message-ID: <435119.c3210809914@nixpkgs.nixlore.dev>
In-Reply-To: <435119@nixpkgs.nixlore.dev>
References: <435119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435119#issuecomment-3210809914
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked the commits from https://github.com/NixOS/nixpkgs/pull/433515
This way we can simplify the patch to `install.pm` because we can actually run the `cpanm` executable from the PATH now instead of the hack I was doing.

Also, I opened some upstream PRs that I vendored here.
