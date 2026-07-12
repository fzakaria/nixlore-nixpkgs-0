From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] orca-slicer: 2.3.2 -> 2.4.0
Date: Sun, 12 Jul 2026 16:10:18 +0000
Message-ID: <536263.c4951861009@nixpkgs.nixlore.dev>
In-Reply-To: <536263@nixpkgs.nixlore.dev>
References: <536263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536263#issuecomment-4951861009
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer to err on the side of caution. IMHO the risk of breakage is far greater than the potential benefit.

I too use 2.4 because it adds a functionality that I want/need but that's for me to opt-into.

Stable users can generally wait for the next release as long as the package still functions as it did on release day. Small patches can be backported but this is a minor release of a hugely complex piece of software that even has hardware dependencies. I don't think we should risk breaking someone's printer unexpectedly.
