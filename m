From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] treewide: transition away from unittestFlagsArray
Date: Sun, 11 Oct 2026 20:27:04 +0000
Message-ID: <572090.c6113389473@nixpkgs.nixlore.dev>
In-Reply-To: <572090@nixpkgs.nixlore.dev>
References: <572090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572090#issuecomment-6113389473
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Changed from `throw` to `lib.warn`
* Use long form / joined flags
* Use more `finalAttrs`

Re-tested all commits (before the last rebase I just did to fix merge conflicts).

Broken packages (before this PR), so untested: `python3Packages.zdaemon` `python3Packages.pulsar-client` `python3Packages.pgsanity` `python3Packages.panphon` `python3Packages.epitran` `python3Packages.clustershell` `macs2`
