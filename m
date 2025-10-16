From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curseofwar, curseofwar-sdl: move to by-name, modernize
Date: Thu, 16 Oct 2025 14:18:52 +0000
Message-ID: <451040.c3411139326@nixpkgs.nixlore.dev>
In-Reply-To: <451040@nixpkgs.nixlore.dev>
References: <451040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451040#issuecomment-3411139326
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we also enable strictDeps?

Done! Please take a look at the changes and any feedback is appreciated, thank you.

Edit: _Actually I will make another change, so only one of the two frontends can be enabled..._ Done! Now it only proceeds if exactly one frontend is enabled.
