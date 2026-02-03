From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] makemkv: 1.18.2 -> 1.18.3
Date: Tue, 03 Feb 2026 04:33:16 +0000
Message-ID: <486388.c3838997207@nixpkgs.nixlore.dev>
In-Reply-To: <486388@nixpkgs.nixlore.dev>
References: <486388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486388#issuecomment-3838997207
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I guess for MakeMKV, we pretty much just always need to backport, don't we?

However, I think it would be better to backport via label if possible. I think the NixOS committers have been pretty swamped lately, and if we are able to backport via label it should enable us to automerge provided everything works as expected. I can go kick that off.

edit: Created #486471 via label. I'll move forward in getting it merged since the diff is identical (unsurprisingly.) I'll try to remember that this needs to be done in the future.
