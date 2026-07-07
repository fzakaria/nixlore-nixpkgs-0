From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchPnpmDeps: fix changed hashes due to sqlite bump by reverting to old format
Date: Tue, 07 Jul 2026 12:38:12 +0000
Message-ID: <538919.c4903869693@nixpkgs.nixlore.dev>
In-Reply-To: <538919@nixpkgs.nixlore.dev>
References: <538919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538919#issuecomment-4903869693
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed some hashes in the 2 last force pushes, I'm not 100% sure why were they broken in the first place, but I'm guessing it was my broken clipboard setup with `ssh -Y` + `tmux` + `xsel` that always desyncs the `DISPLAY` env var.
