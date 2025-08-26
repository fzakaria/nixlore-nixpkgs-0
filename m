From: "taha-yassine" <taha-yassine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypager: 3.0.1 -> 3.0.0
Date: Tue, 26 Aug 2025 18:24:27 +0000
Message-ID: <436993.r3156816088@nixpkgs.nixlore.dev>
In-Reply-To: <436993@nixpkgs.nixlore.dev>
References: <436993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436993#pullrequestreview-3156816088
X-GitHub-Login: taha-yassine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand what triggered this downgrade. I originally packaged `pypager` for `aider-chat`, but it was removed in https://github.com/NixOS/nixpkgs/commit/973913863027b4e3ab7cacb6d8e84e1ccaa59eba so it's no longer needed, and I can't find any other nixpkgs package relying on it, so I guess it can be removed.
