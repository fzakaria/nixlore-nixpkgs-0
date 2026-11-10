From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.platforms: preprocess instead of generating at eval time
Date: Tue, 10 Nov 2026 23:01:38 +0000
Message-ID: <550871.c6781677976@nixpkgs.nixlore.dev>
In-Reply-To: <550871@nixpkgs.nixlore.dev>
References: <550871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550871#issuecomment-6781677976
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI my original thinking was that we shouldn't have lists at all — neither stored nor computed. It was only reverted to being lists years ago because of how `nix-env --meta` worked. But we thankfully stopped using that, so now we can consider other options.
