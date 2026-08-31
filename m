From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draupnir: hostfix for broken nodejs 24.19
Date: Mon, 31 Aug 2026 01:54:27 +0000
Message-ID: <557949.c5472740197@nixpkgs.nixlore.dev>
In-Reply-To: <557949@nixpkgs.nixlore.dev>
References: <557949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557949#issuecomment-5472740197
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure this is the right solution. I can't find a concrete nodejs support policy for Draupnir, but the install from source documentation points to NodeJS 24 as only supported version.

Personally, I feel like this is the wrong way to fix this compared to reverting whichever NodeJS 24 bump broke NodeJS itself.
Perhaps others could share some thoughts too?
