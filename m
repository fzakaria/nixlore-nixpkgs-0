From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hddtemp: allow to use shell wildcards & eval when building a list of drives to monitor
Date: Fri, 16 Oct 2026 20:59:05 +0000
Message-ID: <566889.r5553636137@nixpkgs.nixlore.dev>
In-Reply-To: <566889@nixpkgs.nixlore.dev>
References: <566889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566889#pullrequestreview-5553636137
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please can you update the option example for `services.hddfancontrol.settings.<name>.disks` to use `$()` instead of backticks ` `` ` around the find example. (othewise a different hddtemp shellcheck is hit)

otherwise lgtm - have tested a local nixosConfiguration
