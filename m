From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Fri, 27 Feb 2026 07:21:02 +0000
Message-ID: <494583.c3971271148@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-3971271148
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the *ceph* NixOS tests pass.
A few mgr modules can't be imported because of some new Python dependencies, however this only disables some features (of course I'll add those packages eventually).
However, the tests passing means that this.… uhh.… _thing_ of a change probably works in and of itself, with potential canary tests being the next step, followed by a thorough code cleanup.
