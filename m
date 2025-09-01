From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frigate: Add preCheckConfig
Date: Mon, 01 Sep 2025 19:45:46 +0000
Message-ID: <433539.c3243163575@nixpkgs.nixlore.dev>
In-Reply-To: <433539@nixpkgs.nixlore.dev>
References: <433539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433539#issuecomment-3243163575
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume we're talking about dummy secrets here?

Yes, since any real secrets would be pointless. But Frigate will fail check config if its config refers to an env var that is not set.
