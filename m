From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-unwrapped: drop unused fish/nodejs/python from nativeCheckInputs
Date: Wed, 24 Jun 2026 13:35:42 +0000
Message-ID: <534903.c4789851274@nixpkgs.nixlore.dev>
In-Reply-To: <534903@nixpkgs.nixlore.dev>
References: <534903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534903#issuecomment-4789851274
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I can speak for the fish maintainers in saying that we'd prefer if fish wasn't used here unless absolutely necessary. It blows up the number of rebuilds from bumping fish.
