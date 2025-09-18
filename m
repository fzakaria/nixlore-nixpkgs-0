From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildKernelModule: init
Date: Thu, 18 Sep 2025 05:15:25 +0000
Message-ID: <443122.c3305458978@nixpkgs.nixlore.dev>
In-Reply-To: <443122@nixpkgs.nixlore.dev>
References: <443122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443122#issuecomment-3305458978
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My initial motivation for this was to make the update scripts (nix-update-script) work, as they seemed to break if we have `${kernel.version}` in `version`. (Pointed out in https://github.com/NixOS/nixpkgs/pull/442915#issue-3415095464) Having an update script working properly, makes kernel module maintenance a little easier IMO :D

We are duplicating a lot of code in kernel module packages here and there and this intended to clean up some code.
