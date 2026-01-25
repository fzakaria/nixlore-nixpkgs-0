From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] en-croissant: 0.11.1 -> 0.12.2
Date: Sun, 25 Jan 2026 13:46:51 +0000
Message-ID: <483350.c3796686806@nixpkgs.nixlore.dev>
In-Reply-To: <483350@nixpkgs.nixlore.dev>
References: <483350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483350#issuecomment-3796686806
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a commit which reorders some stuff. e.g. it puts `jq` and `moreutils` with the other `nativeBuildInputs` stuff in the top package list.
Also added a `pnpm = pnpm_10` for less churn when changing pnpm versions.
I also put `-bad` below the others, since it wasn't alphabetical anyways (`-bad` comes before `-base`).
Sorry for being so particular about these things.

If you agree with the changes, please squash them into the previous commit.
