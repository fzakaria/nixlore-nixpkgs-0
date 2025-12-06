From: "mnixry" <mnixry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: evdi
Date: Sat, 06 Dec 2025 20:53:43 +0000
Message-ID: <467780.c3621108858@nixpkgs.nixlore.dev>
In-Reply-To: <467780@nixpkgs.nixlore.dev>
References: <467780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467780#issuecomment-3621108858
X-GitHub-Login: mnixry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Same problem here, even the latest kernel (6.18) module fails to build with similar error output
> Changing to nixpkgs#linuxPackages_6_17 solves the issue. The latest release of evdi was written for linux kernel version 6.17

@carbonnelleg The git version of `evdi` seems to have added the support of 6.18 kernel that not yet released. 

Workarounds for using latest git version is mentioned above, and I'll create a bump PR once the new version of `evdi` released
