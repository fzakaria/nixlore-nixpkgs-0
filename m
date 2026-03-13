From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uqbar: disable failing tests
Date: Fri, 13 Mar 2026 17:24:14 +0000
Message-ID: <499403.r3945762183@nixpkgs.nixlore.dev>
In-Reply-To: <499403@nixpkgs.nixlore.dev>
References: <499403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499403#pullrequestreview-3945762183
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Verified that the disabled tests also fail when run without nixpkgs packaging, so I agree with the change
- Verified that the package builds on `x86_64-linux` and `aarch64-linux` with both Python 3.13 and 3.14
