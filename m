From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.43.0 -> 0.44.1
Date: Wed, 03 Jun 2026 07:31:10 +0000
Message-ID: <525473.c4610069007@nixpkgs.nixlore.dev>
In-Reply-To: <525473@nixpkgs.nixlore.dev>
References: <525473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525473#issuecomment-4610069007
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may find `nix-update` handy, it can bump versions, fetch hashes, build after the update and generate commits with standard messages. Usually after I see a new version I do `nix-update gemini-cli --build` and only do a PR if it fails (i.e. if it requires manual intervention) or if the queue is too long.
