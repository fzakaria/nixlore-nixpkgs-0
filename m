From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromSavannah: update url
Date: Sun, 20 Jul 2025 22:49:19 +0000
Message-ID: <427024.c3094840946@nixpkgs.nixlore.dev>
In-Reply-To: <427024@nixpkgs.nixlore.dev>
References: <427024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427024#issuecomment-3094840946
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps a follow up to not using snapshots and converting `fetchFromSavannah` to `fetchFromCGit` as it seems like the savannah admins are going to do away with snapshots and have already done for some packages. Some GNU savannah packages also aren't deterministic (like nmh) and I don't know if it's because they were snapshots and not fetched from git.

- https://www.mail-archive.com/bug-gnulib%40gnu.org/msg48636.html

Or maybe we should just be using `mirror://gnu` for Savannah packages from now on? I think this is a bigger rabbit hole than I previously thought.
