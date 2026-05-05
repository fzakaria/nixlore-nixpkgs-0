From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgbadger: 12.4 -> 13.2
Date: Tue, 05 May 2026 15:47:42 +0000
Message-ID: <516916.c4380851666@nixpkgs.nixlore.dev>
In-Reply-To: <516916@nixpkgs.nixlore.dev>
References: <516916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516916#issuecomment-4380851666
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changelog for 13.0 reports the following breaking change:

  - Change the way LOG level events reported in the Events reports are
    stored. Some of them was still reported and counted as errors instead
    as LOG level entries. The fix is to stored and report them as EVENTLOG
    to differentiate them from queries. This change introduce a backward
    compatibility break when pgbadger is used in incremental mode. You will
    just have the double behavior during the week of the upgrade.
    Thanks to Matti Linnanvuori for the report.

I don't think this requires an update to the release notes.
