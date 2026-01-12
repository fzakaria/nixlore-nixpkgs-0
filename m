From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: remove /nix/store paths in macro file
Date: Mon, 12 Jan 2026 18:06:39 +0000
Message-ID: <478948.c3739816903@nixpkgs.nixlore.dev>
In-Reply-To: <478948@nixpkgs.nixlore.dev>
References: <478948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478948#issuecomment-3739816903
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the bin is still used for `rpmbuild` which may rely on those macros.

Like I said, the only option at that point will be to make a stripped out version where you only get `bin/rpm` and no other utils. But I'm not sure how much maintenance effort that will be (and I'm not willing to commit to maintaining that myself).
