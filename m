From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go_1_25: v1.25.3 on 25.05 but v1.25.2 on master
Date: Tue, 04 Nov 2025 08:51:19 +0000
Message-ID: <456759.c3484664217@nixpkgs.nixlore.dev>
In-Reply-To: <456759@nixpkgs.nixlore.dev>
References: <456759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456759#issuecomment-3484664217
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Related to https://github.com/NixOS/nixpkgs/pull/451802 which is only in staging and not yet merged into master?

Please check out 
https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#flow-of-merged-pull-requests
and track via https://nixpkgs-tracker.ocfox.me/?pr=451802

> I'm still wondering why 25.05 is ahead of unstable's go_latest though

The backports are done manually and it is not a mass rebuild for the stable branch, which still defaults to 1.24, so it doesn't need to go through the staging-release cycle.


If you want to consume the latest Go toolchain downsteam earlier, use an overlay.
