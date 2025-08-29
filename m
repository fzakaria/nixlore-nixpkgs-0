From: "dsg22" <dsg22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nfs-ganesha: Build with Ceph and DBus support
Date: Fri, 29 Aug 2025 23:34:31 +0000
Message-ID: <432492.c3238712182@nixpkgs.nixlore.dev>
In-Reply-To: <432492@nixpkgs.nixlore.dev>
References: <432492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432492#issuecomment-3238712182
X-GitHub-Login: dsg22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, the v7.0 patch is ready. Needed to upgrade ntirpc as well. I added it to this PR, but let me know if you prefer me to split them up.

I also tested this on nixpkgs master, since the build failures seem to be fixed now. NFS serving works, no problems observed.
