From: "vomba" <vomba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] velero: 1.18.0 -> 1.18.2
Date: Sat, 08 Aug 2026 09:27:23 +0000
Message-ID: <521931.c5225511875@nixpkgs.nixlore.dev>
In-Reply-To: <521931@nixpkgs.nixlore.dev>
References: <521931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521931#issuecomment-5225511875
X-GitHub-Login: vomba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Superseded by https://github.com/NixOS/nixpkgs/pull/550435

This auto-update still uses `owner = "vmware-tanzu"`, but master has moved to `velero-io`. Merging this as-is would regress the source owner.
