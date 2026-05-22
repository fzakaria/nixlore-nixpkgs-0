From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fuse removal blocked by ntfs3g
Date: Fri, 22 May 2026 20:41:23 +0000
Message-ID: <522984.c4522568028@nixpkgs.nixlore.dev>
In-Reply-To: <522984@nixpkgs.nixlore.dev>
References: <522984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522984#issuecomment-4522568028
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that fuse2 is not needed if you compile ntfs-3g with `--with-fuse=internal`
