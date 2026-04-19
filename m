From: "m1-s" <m1-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: Add extra required features
Date: Sun, 19 Apr 2026 15:37:16 +0000
Message-ID: <511413.r4136175303@nixpkgs.nixlore.dev>
In-Reply-To: <511413@nixpkgs.nixlore.dev>
References: <511413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511413#pullrequestreview-4136175303
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am fine with this best effort approach. 

However, I am wondering how complicated it would be to implement the dev net check properly which would make the `requireDevNetSandbox` option obsolete.
By proper I mean iterating over the vlan config and check whether any vlan contains at least one container and one vm.
