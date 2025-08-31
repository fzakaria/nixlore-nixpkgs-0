From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-25.05] treewide: pytestFlagsArray -> enabledTestPaths (trivial)
Date: Sun, 31 Aug 2025 07:54:52 +0000
Message-ID: <438727.c3239882994@nixpkgs.nixlore.dev>
In-Reply-To: <438727@nixpkgs.nixlore.dev>
References: <438727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438727#issuecomment-3239882994
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff looks good.

I'm not sure if we want to backport these changes, as it would break existing user-side overriding of `pytestFlagsArray`. Even though `pytestFlagsArray` is already deprecated on the stable branch, there's no workaround when overriding.

Cc:
@hexa @mweinelt @natsukium (Python)
@philiptaron @wolfgangwalther (structured attributes)
