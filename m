From: "belamu" <belamu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.skanlite: crash with "Could not register app ID"
Date: Sun, 29 Mar 2026 09:46:55 +0000
Message-ID: <504647.c4149808074@nixpkgs.nixlore.dev>
In-Reply-To: <504647@nixpkgs.nixlore.dev>
References: <504647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504647#issuecomment-4149808074
X-GitHub-Login: belamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK, that looks like https://bugs.kde.org/show_bug.cgi?id=515746

Yes, looks the same. Would it be good to revert the nixpkgs version to the one before the mentioned change? But the `skanlite/default.nix` does not mention a version, so it is somehow automaticly updated?
