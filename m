From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.datalad: migrate wrapper to by-name
Date: Tue, 24 Nov 2026 17:12:24 +0000
Message-ID: <592364.c7138845513@nixpkgs.nixlore.dev>
In-Reply-To: <592364@nixpkgs.nixlore.dev>
References: <592364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592364#issuecomment-7138845513
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TL;dr This is unnecessary. It adds bloat to the repo -- an extra directory and a redundant stub file in place of a single line in `-all-packages.nix`.

Please read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy)
