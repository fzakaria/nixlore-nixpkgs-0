From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/miniflux: add options for all secret files
Date: Thu, 21 Aug 2025 13:24:53 +0000
Message-ID: <429983.r3140677663@nixpkgs.nixlore.dev>
In-Reply-To: <429983@nixpkgs.nixlore.dev>
References: <429983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429983#pullrequestreview-3140677663
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sorry, this is a no from me as-is. I don't see the value in the credentials file/script abstraction for most of the environment variables. We can rename the option to make it clear it's an EnvironmentFile and if really necessary expose a pgpass file option.
