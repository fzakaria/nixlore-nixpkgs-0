From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/sddm: pam_zfs_key not rendered for SDDM after structured PAM conversion
Date: Fri, 01 May 2026 14:37:42 +0000
Message-ID: <515321.c4359807601@nixpkgs.nixlore.dev>
In-Reply-To: <515321@nixpkgs.nixlore.dev>
References: <515321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515321#issuecomment-4359807601
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't been able to reproduce the issue. The way it works (both before and after the change you referenced) is that the `login` service has the `pam_zfs_key` rules, and the `sddm` service simply references the `login` stack.

Could you share more of your config from when it was working? Include how you set up SDDM, ZFS, and anything PAM related.
