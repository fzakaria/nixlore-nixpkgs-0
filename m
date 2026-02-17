From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] signal-desktop: fix darwin build
Date: Tue, 17 Feb 2026 19:57:04 +0000
Message-ID: <438033.r3815882987@nixpkgs.nixlore.dev>
In-Reply-To: <438033@nixpkgs.nixlore.dev>
References: <438033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438033#pullrequestreview-3815882987
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`aarch64-linux` is still working, can't test the darwin build.

This will slightly conflict with https://github.com/NixOS/nixpkgs/pull/487711, long term it would be nice to move some of the darwin specific code into the hook.

I would appreciate if someone interested in the darwin build joined the `signal-desktop` maintainers, otherwise it will probably bitrot after few updates.
