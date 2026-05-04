From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Add extra substitution for `bashcompletiondir` in M4 script
Date: Mon, 04 May 2026 20:39:07 +0000
Message-ID: <516228.c4374314368@nixpkgs.nixlore.dev>
In-Reply-To: <516228@nixpkgs.nixlore.dev>
References: <516228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516228#issuecomment-4374314368
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand how you're reaching this code path.

https://github.com/openzfs/zfs/blob/2de4f4c742e71db9e3d9b3978864f10d30a66ece/config/zfs-build.m4#L676-L686

The vendor should not match any of those and should fall through to the default.

https://github.com/openzfs/zfs/blob/2de4f4c742e71db9e3d9b3978864f10d30a66ece/config/zfs-build.m4#L562-L596

Are you overriding the zfs package in other ways?
