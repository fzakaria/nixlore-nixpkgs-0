From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chef-cli: 5.6.23 -> 6.1.29
Date: Sat, 25 Apr 2026 02:13:43 +0000
Message-ID: <513120.rc3141144122@nixpkgs.nixlore.dev>
In-Reply-To: <513120@nixpkgs.nixlore.dev>
References: <513120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513120#discussion_r3141144122
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chef-cli/Gemfile b/pkgs/by-name/ch/chef-cli/Gemfile
> @@ -1,4 +1,2 @@
>  source 'https://rubygems.org'
> -gem "chef-cli"

IMO, the simplest path is to keep the Gemfile unpinned (gem "chef-cli") and stick with bundlerUpdateScript. The lock file already pins the exact version.
