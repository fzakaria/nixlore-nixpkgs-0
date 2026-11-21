From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ntfs3g: unable to mount with kernel ntfs driver
Date: Sat, 21 Nov 2026 11:16:53 +0000
Message-ID: <534620.c7061787035@nixpkgs.nixlore.dev>
In-Reply-To: <534620@nixpkgs.nixlore.dev>
References: <534620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534620#issuecomment-7061787035
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#538047 made `boot.supportedFilesystems.ntfs` pull in ntfsprogs-plus on kernel 7.1 and up instead of ntfs-3g, which should mostly fix this.
