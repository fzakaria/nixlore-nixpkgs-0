From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs_2_4: more backports
Date: Thu, 13 Aug 2026 13:31:04 +0000
Message-ID: <552221.c5281094784@nixpkgs.nixlore.dev>
In-Reply-To: <552221@nixpkgs.nixlore.dev>
References: <552221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552221#issuecomment-5281094784
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't typically be comfortable with backporting patches to zfs, but in this case I'll make an exception given stgraber has already run it in production for a month, and I trust him.

For 7.1 compatibility, I'm going to push back more. If you want to loosen this from upstream let's keep it to zfs_unstable only (which also should receive this crash backport).
