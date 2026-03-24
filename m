From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus-engines.mozc not enumerated on NixOS unstable: ibus-with-plugins only points to share/ibus/component/, while Mozc installs into share/ibus/components/
Date: Tue, 24 Mar 2026 04:32:55 +0000
Message-ID: <502103.c4115330608@nixpkgs.nixlore.dev>
In-Reply-To: <502103@nixpkgs.nixlore.dev>
References: <502103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502103#issuecomment-4115330608
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened a PR to fix this issue.
If other people are having the same issue, I created a simple overlay to temporarily fix the issue before the PR gets merged.
https://github.com/NixOS/nixpkgs/pull/502923#issuecomment-4115325905
