From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cockpit-zfs: use Python from cockpit, drop firewalld dependency
Date: Wed, 04 Feb 2026 10:33:06 +0000
Message-ID: <486802.c3846623044@nixpkgs.nixlore.dev>
In-Reply-To: <486802@nixpkgs.nixlore.dev>
References: <486802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486802#issuecomment-3846623044
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I see, I forgot to include the python3.12 pin when I was doing `git add -p`. And it worked for me because in my NixOS config I just override the derivation completely with my own copy when working on it.
