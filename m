From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nebula: 1.11.2 -> 1.12.0
Date: Sun, 01 Nov 2026 13:08:17 +0000
Message-ID: <581734.r5728164820@nixpkgs.nixlore.dev>
In-Reply-To: <581734@nixpkgs.nixlore.dev>
References: <581734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581734#pullrequestreview-5728164820
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for opening this PR!

I'm a bit surprised the tests are passing for you because for me they were failing when i tried to do the bump. But that was both with and without the bump. So they might just be flaky. Especially given that they mostly seem to be passing on hydra: https://hydra.nixos.org/jobset/nixos/unstable#tabs-jobs

Regarding the mentioned breaking changes, it's probably fine not to mention them and do the update at all right now (we're in a breaking changes freeze due to the upcoming 26.11 release) but i haven't really looked at it that much.
