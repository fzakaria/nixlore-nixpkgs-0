From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.setproctitle: disable crashing tests on Darwin
Date: Sun, 18 Jan 2026 20:29:52 +0000
Message-ID: <481408.c3765713551@nixpkgs.nixlore.dev>
In-Reply-To: <481408@nixpkgs.nixlore.dev>
References: <481408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481408#issuecomment-3765713551
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Targeting staging-next since it’s apparently already broken there. This only rebuilds on Darwin. Once it’s backported, it should be retargeted to release-25.11 (which I expect will be a manual process).
