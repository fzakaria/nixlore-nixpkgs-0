From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovn: 25.09.0 -> 25.09.1
Date: Sun, 07 Dec 2025 19:02:55 +0000
Message-ID: <466293.c3622906734@nixpkgs.nixlore.dev>
In-Reply-To: <466293@nixpkgs.nixlore.dev>
References: <466293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466293#issuecomment-3622906734
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test is failing because a refactoring change enabled a scapy-based test case by mistake, and we don't install scapy in the test env. Posted patch upstream: https://patchwork.ozlabs.org/project/ovn/patch/20251207185534.31319-1-ihar.hrachyshka@gmail.com/

We can either backport the patch here, or enable scapy in test env: https://github.com/NixOS/nixpkgs/pull/468757
