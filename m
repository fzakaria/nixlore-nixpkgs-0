From: "sotormd" <sotormd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kloak: init at 0.7.8-1
Date: Tue, 07 Apr 2026 12:18:19 +0000
Message-ID: <507060.c4198883358@nixpkgs.nixlore.dev>
In-Reply-To: <507060@nixpkgs.nixlore.dev>
References: <507060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507060#issuecomment-4198883358
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current upstream kloak triggers a runtime error on wlroots environments that include https://github.com/swaywm/wlroots/commit/8dec751a6d84335fb04288b8efab6dd5c90288d3 (e.g. NixOS).

Debian appears to patch wlroots to avoid this behavior, which is why this derivation worked when tested on Debian despite using the same version.

An upstream issue (https://github.com/Whonix/kloak/issues/13) and PR (https://github.com/Whonix/kloak/pull/14) have been opened.

I've updated this derivation to include the patch from the PR and tested it on NixOS under wlroots to confirm that it works as expected.

(Notifying previous reviewers @MiniHarinn @tree-sapii)
