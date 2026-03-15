From: "ItsLiyua" <ItsLiyua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Sun, 15 Mar 2026 15:43:49 +0000
Message-ID: <479368.c4063254318@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-4063254318
X-GitHub-Login: ItsLiyua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems like a good compromise to me. You'd have to add the hash as an overridable parameter as well tho since otherwise we would still have to manually update the hash in nixpkgs everytime. That way the people who want download at buildtime can deal with the hassle of updating the hash when necessary and there won't have to be a PR of every new update of the launcher
