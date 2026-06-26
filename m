From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs_2_4: apply patch for #18366 (dedup=on data corruption)
Date: Fri, 26 Jun 2026 07:28:57 +0000
Message-ID: <535501.c4807308473@nixpkgs.nixlore.dev>
In-Reply-To: <535501@nixpkgs.nixlore.dev>
References: <535501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535501#issuecomment-4807308473
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, the FODs that triggered this in practice were ridiculous and it was a handful of corrupted files out of hundreds of thousands. I'm having trouble reproducing this from a public binary cache with substituting multiple copies of texliveFull, but will keep trying. It seems to be a race that can trigger if you have a lot of cores when ZFS dedupes something.
