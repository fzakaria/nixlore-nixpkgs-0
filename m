From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima-additional-guestagents: remove unused inputs
Date: Tue, 20 Jan 2026 10:41:06 +0000
Message-ID: <479581.c3772199789@nixpkgs.nixlore.dev>
In-Reply-To: <479581@nixpkgs.nixlore.dev>
References: <479581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479581#issuecomment-3772199789
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not. The Nix model seems to (deliberately) not support sister dependency style usecases.

"lima" and "lima-full" (or "lima-with-hogehoge") seems to be the Nix way. The remaining question then, is whether the additional guest agents package should even exist, as it seems to be useless as a package.

Maybe have lima-full, that mainly consists of the additional guest agents but also builds and exports lima, so then we'd have lima and lima-full?
