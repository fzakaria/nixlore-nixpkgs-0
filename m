From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-patchelf: Fix ignore-missing for dlopen with multiple sonames
Date: Mon, 02 Feb 2026 11:52:11 +0000
Message-ID: <485011.r3738916265@nixpkgs.nixlore.dev>
In-Reply-To: <485011@nixpkgs.nixlore.dev>
References: <485011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485011#pullrequestreview-3738916265
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@LRFLEW Sorry this one seems to have slipped through the cracks.
From now on, please ping me aggressively until this lands.

I see your point here, and again, I am convinced by the principle.

Could you rebase, address the comments, and provide minimal testing ?
I would group all your .note.dlopen tests into some dlopen_feature_tests.
