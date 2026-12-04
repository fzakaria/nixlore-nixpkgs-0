From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] planetblupi: init at 1.16.0-beta1
Date: Fri, 04 Dec 2026 00:55:26 +0000
Message-ID: <583741.c7397299241@nixpkgs.nixlore.dev>
In-Reply-To: <583741@nixpkgs.nixlore.dev>
References: <583741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583741#issuecomment-7397299241
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at the darwin failure, it seems like it will need a small patch in sdl-kitchensink (fixed upstream after 1.0.13)

Rebased on current master, and dropped the custom SDL2 CMake module - I assume that's what you were vaguely referencing (https://github.com/katajakasa/SDL_kitchensink/commit/0f12a701fe21a3c52269996199bc4e3c541472f8).

If Darwin needs anything else, then I don't care… unless Apple wants to pay me and send me free hardware to look after their walled garden of misery.
