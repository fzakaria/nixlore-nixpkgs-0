From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uefi-firmware-parser: fix pname to match dist metadata
Date: Wed, 19 Aug 2026 03:28:39 +0000
Message-ID: <554072.c5337150353@nixpkgs.nixlore.dev>
In-Reply-To: <554072@nixpkgs.nixlore.dev>
References: <554072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554072#issuecomment-5337150353
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rename should be done without `warnAlias` so that it is converted by the script, and the transition period is longer. So just `old = new; # Added 2026-08-19`
