From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] zfs_2_4: init at 2.4.0
Date: Mon, 22 Dec 2025 13:09:03 +0000
Message-ID: <472150.c3682037314@nixpkgs.nixlore.dev>
In-Reply-To: <472150@nixpkgs.nixlore.dev>
References: <472150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472150#issuecomment-3682037314
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR does not change the default zfs version, so how did you select it? Likely the mismatch is your configuration or an issue on your system. Are you using `
boot.zfs.package` ?
