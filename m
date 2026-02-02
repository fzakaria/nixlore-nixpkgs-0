From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables: fix reproducibility
Date: Mon, 02 Feb 2026 08:00:35 +0000
Message-ID: <485918.c3833556824@nixpkgs.nixlore.dev>
In-Reply-To: <485918@nixpkgs.nixlore.dev>
References: <485918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485918#issuecomment-3833556824
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Comparing with master (using `--checkout base` introduced in https://github.com/Mic92/nixpkgs-review/pull/583) above suggests some failures were in fact introduced in this PR - but I can't reproduce the failures (tried mir, qmenumodel, libayatana-common, lomiri.lomiri-indicator-datetime) when I trigger the builds manually :confused: . I guess maybe they failed because of running out of resources with nixpkgs-review building many in parallel on a cold cache?
