From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] taisei: on darwin now!
Date: Tue, 19 May 2026 13:12:32 +0000
Message-ID: <521761.r4319056357@nixpkgs.nixlore.dev>
In-Reply-To: <521761@nixpkgs.nixlore.dev>
References: <521761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521761#pullrequestreview-4319056357
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for putting the work to build taisei on macos!

I have left a few comments and would appreciate to know why some of these changes were made.

As said in a comment, this breaks the `x86_64-linux` build, but it builds again if I restore `(lib.mesonEnable "vfs_zip" false)`, remove the `gtk-update-icon-cache` bits in the `postInstall` and disable lto.
