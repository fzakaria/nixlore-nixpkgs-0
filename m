From: "augustomelo" <augustomelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fuse: fileSystems entries fail after fuse2 removal: nothing provides mount.fuse
Date: Mon, 07 Dec 2026 12:23:01 +0000
Message-ID: <598736.c7481891240@nixpkgs.nixlore.dev>
In-Reply-To: <598736@nixpkgs.nixlore.dev>
References: <598736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598736#issuecomment-7481891240
X-GitHub-Login: augustomelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @mweinelt, sorry for the ping. Since you led #526161, I think this is related. My fuse.* fileSystems mount stopped working around October 30, but I only noticed after rebooting the VM, because the share stayed mounted until then. libmount no longer finds a mount.fuse helper; only mount.fuse3 is installed.
