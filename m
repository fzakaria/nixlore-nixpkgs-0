From: "alberand" <alberand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libxfs: 6.17.0 -> 6.19.0
Date: Tue, 27 Jan 2026 17:24:12 +0000
Message-ID: <477303.c3806487743@nixpkgs.nixlore.dev>
In-Reply-To: <477303@nixpkgs.nixlore.dev>
References: <477303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477303#issuecomment-3806487743
X-GitHub-Login: alberand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main change in defaults is parent pointers are now enabled. These are extended attributes on an inode pointing to the parent inode. This will allow XFS's online repair/health system to work.
