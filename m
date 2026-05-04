From: "panicrune" <panicrune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anki-sync-server: fix custom baseDirectory
Date: Mon, 04 May 2026 14:08:51 +0000
Message-ID: <487050.c4371722773@nixpkgs.nixlore.dev>
In-Reply-To: <487050@nixpkgs.nixlore.dev>
References: <487050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487050#issuecomment-4371722773
X-GitHub-Login: panicrune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had deliberately posted it here instead of making a second PR later, as this only modifies and in my opinion enhances the contribution made within this PR (by adding documentation and a test case)

I also don't like the fact that a static group and user is allocated for no reason if the default dir is used and dynamic user is active.

Please consider adding these changes to your PR, personally i think this will make it more rounded in general and easier to merge since it will not change the default behavior of the module this way.
