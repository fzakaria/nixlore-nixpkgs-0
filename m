From: "Masrepus" <Masrepus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.ha_mcp_tools: Add ha-mcp Python module as explicit dependency
Date: Sun, 30 Aug 2026 08:32:02 +0000
Message-ID: <557702.c5467652186@nixpkgs.nixlore.dev>
In-Reply-To: <557702@nixpkgs.nixlore.dev>
References: <557702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557702#issuecomment-5467652186
X-GitHub-Login: Masrepus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, didn't expect the release to happen that early, but yes: For old installs like yours, it doesn't seem to make a difference whether it's in the dependency list or not. For new installs though, it does need to be in there, so I figured this change could be made independently of the new stable release.

It being out now is even better of course
