From: "arunanshub" <arunanshub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: preload: Not doing anything?
Date: Sat, 31 Jan 2026 18:03:07 +0000
Message-ID: <465407.c3828939203@nixpkgs.nixlore.dev>
In-Reply-To: <465407@nixpkgs.nixlore.dev>
References: <465407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465407#issuecomment-3828939203
X-GitHub-Login: arunanshub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry in advance for necrobumping. I had no idea preload-rs was added to nixpkgs. Anyway preload-rs has been rewritten. It does not aim to be bug-for-bug compatible with the original preload. Instead, it is built on the original thesis of preload. In other words, it is a brand new implementation with 0 reference from the original preload.

> EDIT: also, the successor seems to be vibe-coded (e.g. [arunanshub/preload-rs#159](https://github.com/arunanshub/preload-rs/pull/159)) so I'm not sure even that will work well.

it was just me experimenting with codex at that time since it was the hype. Wasn't going to merge it anyway.
