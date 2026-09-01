From: "AlecVercruysse" <AlecVercruysse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: escape properly ignorePatterns
Date: Tue, 01 Sep 2026 11:05:32 +0000
Message-ID: <555801.r5077230122@nixpkgs.nixlore.dev>
In-Reply-To: <555801@nixpkgs.nixlore.dev>
References: <555801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555801#pullrequestreview-5077230122
X-GitHub-Login: AlecVercruysse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Apologies for the delay--thank you, this works great. Note that I tested it by backporting the patch to 26.05. syncthing-init now exits 0 and the apostrophe'd ignorePatterns show up in syncthing's GUI.

Reviewed-by: AlecVercruysse <AlecVercruysse@users.noreply.github.com>
