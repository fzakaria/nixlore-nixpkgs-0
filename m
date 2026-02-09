From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: starsector: discussion about settings.json
Date: Mon, 09 Feb 2026 19:49:02 +0000
Message-ID: <486751.c3873509573@nixpkgs.nixlore.dev>
In-Reply-To: <486751@nixpkgs.nixlore.dev>
References: <486751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486751#issuecomment-3873509573
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, personally I never looked into `pkgs/pkgs-lib/formats.nix`, but would this parser be "general" enough to be put in there? Or would it rather be something starsector-specific? That being said, I wonder if we would need to make a basic kotlin/java app just to call the json.org library to parse the file, and later re-emit it too. We could pre-process the comments through the shell, though.
