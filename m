From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitlab: 18.6.4 -> 18.8.3
Date: Sat, 07 Feb 2026 07:57:32 +0000
Message-ID: <485732.c3863897188@nixpkgs.nixlore.dev>
In-Reply-To: <485732@nixpkgs.nixlore.dev>
References: <485732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485732#issuecomment-3863897188
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume we have some instability of hashes here?  I see that ofBorg build did succeed.  If you still have the old source, it might be nice to compare and find the difference.  At least in the past, `leaveDotGit = true` used to be a risk for this.
