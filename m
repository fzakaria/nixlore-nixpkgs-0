From: "andreashgk" <andreashgk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Mon, 12 Jan 2026 20:34:38 +0000
Message-ID: <479368.c3740384893@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3740384893
X-GitHub-Login: andreashgk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless there is a way to prevent the auto-updating behaviour for this launcher this package is flawed. It appears like the hytale launcher will try to replace its own binary when there is a launcher update, which is not possible when it is in the nix store. Either this has to be fixed or there needs to be a way to disable auto updating (haven't seen any info regarding this yet). If this is not fixed the package will likely break a lot.

Also, its probably worth waiting for the game to come out in the first place to see if it doesnt need any extra dependencies like java for instance.

https://github.com/user-attachments/assets/3626e056-7192-4cb1-8e2e-899fa984e748
