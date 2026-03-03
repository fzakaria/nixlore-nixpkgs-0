From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {sigrok-cli, libsigrok, pulseview, libsigrok-sipeed}: bump version, init libsigrok fork
Date: Tue, 03 Mar 2026 04:48:51 +0000
Message-ID: <483165.c3988644582@nixpkgs.nixlore.dev>
In-Reply-To: <483165@nixpkgs.nixlore.dev>
References: <483165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483165#issuecomment-3988644582
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AwesomeQubic hi! thanks for your PR

since pulseview got broken in master, I came across it)

given that pulseview does require a bump rn (upstream boost stopped being compatible with the current version), and that upstream libsigrok didn't merge slogic yet (alas they do seem close), maybe let's just go ahead and merge it.

however i don't really think that temporary not-yet-upstream patches like libsigrok-sipeed belong in nixpkgs — and more like in nixos documentation or wiki
if it makes it to 26.05 — we'll have to add a shim upon removal, which will have to stay there for a while, which is undesirable

~~so... would it be okay for you to not add libsigrok-sipeed, since it seems that you yourself agree it will be upstreamed soon?~~

eeh, if it will be upstreamed soon (in the next two months) — we'll have time to remove it. otherwise we would be justified to have it.

since from what i've checked it appears to be functioning just fine, and that edits appear to coinside with wishes of package maintainer, I'll be merging it
