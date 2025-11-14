From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.proton-core: fix build with bcrypt 72-byte limit
Date: Fri, 14 Nov 2025 14:47:30 +0000
Message-ID: <461528.r3465296771@nixpkgs.nixlore.dev>
In-Reply-To: <461528@nixpkgs.nixlore.dev>
References: <461528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461528#pullrequestreview-3465296771
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Let's not silently truncate passwords.
I'm fine with disabling the test though.
