From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a distrobox package without the /nix mount
Date: Thu, 30 Oct 2025 12:10:50 +0000
Message-ID: <456971.c3467692491@nixpkgs.nixlore.dev>
In-Reply-To: <456971@nixpkgs.nixlore.dev>
References: <456971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456971#issuecomment-3467692491
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should simply be an argument `withNixMount ? true,`, Not separate files
