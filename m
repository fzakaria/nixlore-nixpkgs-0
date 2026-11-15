From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.tests.acl: fix
Date: Sun, 15 Nov 2026 11:05:08 +0000
Message-ID: <588054.c6893379938@nixpkgs.nixlore.dev>
In-Reply-To: <588054@nixpkgs.nixlore.dev>
References: <588054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588054#issuecomment-6893379938
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason a new pull request was created instead of commenting on the existing pull request?

Sorry, I just didn't notice your PR, my bad :)

I'll close this one

> I think the issue is libtool generating lt-setfacl, which can fail if the first invocation of setfacl happens to be a test script not running as root.

Yep, that's exactly it
