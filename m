From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] nixos/miniflux: don't require DATABASE_URL if not createDatabaseLocally
Date: Sun, 30 Nov 2025 04:34:08 +0000
Message-ID: <466476.c3592185924@nixpkgs.nixlore.dev>
In-Reply-To: <466476@nixpkgs.nixlore.dev>
References: <466476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466476#issuecomment-3592185924
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't technically **need** to go to 25.11, but I'd recommend it. I consider this a huge papercut for people upgrading who aren't setting this already.
