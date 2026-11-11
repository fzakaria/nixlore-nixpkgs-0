From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: fetch patches from code.ffmpeg.org
Date: Wed, 11 Nov 2026 21:10:08 +0000
Message-ID: <586893.c6807104438@nixpkgs.nixlore.dev>
In-Reply-To: <586893@nixpkgs.nixlore.dev>
References: <586893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586893#issuecomment-6807104438
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, ffmpeg is a mass rebuild, so you'll have to target the `staging` branch with this one (probably after rebasing this pr on the merge-base of `master` and `staging`) given the hash changes will change ffmpeg's derivation hash. (ci would yell at you about it if it weren't seemingly down.)
