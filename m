From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: fix builds and unbreak on darwin
Date: Wed, 04 Nov 2026 08:52:36 +0000
Message-ID: <581583.c6626717320@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583#issuecomment-6626717320
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the feedback @booxter, I agree on all points. 

I recently joined the libretro team, and an example just came to mind:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/re/retroarch-bare/package.nix#L192

⁠retroarch⁠ is marked broken on ⁠darwin⁠, but the reason was very easy to understand.

For packages with longstanding Hydra failures or those that have never built correctly, the root causes are often unclear. Fixing them requires deep investigation. Adding some context in a comment for packages marked as broken would definitely help, instead of requiring someone to attempt a build first or dig through the Hydra logs.
