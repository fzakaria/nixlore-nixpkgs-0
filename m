From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SDL2_mixer: use vorbisfile
Date: Sat, 10 Oct 2026 23:58:39 +0000
Message-ID: <572514.c6103532849@nixpkgs.nixlore.dev>
In-Reply-To: <572514@nixpkgs.nixlore.dev>
References: <572514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572514#issuecomment-6103532849
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If there should be a comment about this one, the order of the options should probably be changed to put all the disabling of "shared" together.

If all of them are a matter of compile time linking vs runtime dlopen then I'd appreciate that yeah.

EDIT: and yeah I agree with LordGrimmauld here, no objections on setting that option. I just found the name a bit suspicious hence why I asked for a comment explaining what it's actually for.
