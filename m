From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: fix venv creation
Date: Thu, 02 Oct 2025 19:32:45 +0000
Message-ID: <442540.c3362660809@nixpkgs.nixlore.dev>
In-Reply-To: <442540@nixpkgs.nixlore.dev>
References: <442540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442540#issuecomment-3362660809
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is really important and 
fixes a lot of stuff, actually when working also with `uv` and  other tools to create virtual environments:

- They look at `sys._base_executbale` which should be the same analog to `base_prefix` right and if that now points to `/nix/store/82hqqjwsg9xgm0mxmbj495hk6sfwd0iv-python3-3.13.7-env/...` that would be great! @qbisi Could you check?

 This would fix so much! Thanks for this work!
