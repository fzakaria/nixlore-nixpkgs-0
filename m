From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yquake2: 8.60 -> 8.70
Date: Thu, 19 Nov 2026 16:45:22 +0000
Message-ID: <590514.c7015685419@nixpkgs.nixlore.dev>
In-Reply-To: <590514@nixpkgs.nixlore.dev>
References: <590514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590514#issuecomment-7015685419
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mods failing to build on darwin are pre-existing failures, their Makefiles target i386 on Apple Silicon, I will push a fix into this PR shortly.
