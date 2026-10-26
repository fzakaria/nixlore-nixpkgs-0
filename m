From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet: use brotli from nixpkgs instead of vendored copy
Date: Mon, 26 Oct 2026 15:06:42 +0000
Message-ID: <579247.c6419445247@nixpkgs.nixlore.dev>
In-Reply-To: <579247@nixpkgs.nixlore.dev>
References: <579247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579247#issuecomment-6419445247
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks for the quick reply, and glad to see a version bump PR draft.

Correct me if I'm wrong – upstream still vendors brotli, thus https://github.com/NixOS/nixpkgs/pull/579239 does not help close out https://github.com/NixOS/nixpkgs/issues/578375. From my understanding, both this PR and https://github.com/NixOS/nixpkgs/pull/579239 cause the same amount of rebuilds and can both go into master.
