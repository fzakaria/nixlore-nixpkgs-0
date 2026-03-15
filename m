From: "ItsLiyua" <ItsLiyua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Sun, 15 Mar 2026 16:08:04 +0000
Message-ID: <479368.c4063296844@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-4063296844
X-GitHub-Login: ItsLiyua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If that's possible that'd be a good solution. I don't know if a derivation that fetches the hash can exist tho because that hash changes from time to time and therefore the derivation fetching it would have its own hash change from time to time which would make it non-reproducible again. Or the version of the launcher the hash is calculated from has to be pinned in which case we have the same problem as before again.

Then again maybe I'm just not deep enough in the inner workings of nix so there might be a way to do that.
