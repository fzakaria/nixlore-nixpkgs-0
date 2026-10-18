From: "usovalx" <usovalx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hddtemp: allow to use shell wildcards & eval when building a list of drives to monitor
Date: Sun, 18 Oct 2026 19:43:43 +0000
Message-ID: <566889.c6254312765@nixpkgs.nixlore.dev>
In-Reply-To: <566889@nixpkgs.nixlore.dev>
References: <566889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566889#issuecomment-6254312765
X-GitHub-Login: usovalx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please can you update the option example for `services.hddfancontrol.settings.<name>.disks` to use `$()` instead of backticks `` `` `` around the find example. (othewise a different hddtemp shellcheck is hit)
>
> otherwise lgtm - have tested a local nixosConfiguration

I'm not going to touch unrelated package in this PR (and unless I'm missing something - I have updated all tests/examples to use `$(...)` syntax here).
I'll create separate PR for hddfancontrol later this week.
