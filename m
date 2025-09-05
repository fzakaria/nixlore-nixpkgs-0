From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: archipelago: The Wind Waker Client can't find Dolphin Emulator
Date: Fri, 05 Sep 2025 14:36:34 +0000
Message-ID: <440284.c3258586529@nixpkgs.nixlore.dev>
In-Reply-To: <440284@nixpkgs.nixlore.dev>
References: <440284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440284#issuecomment-3258586529
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the version with wrapper should still be called `dolphin-emu`, while the unwrapped executable is called `.dolphin-emu-wrapped`. It's confusing, but you should always be using `dolphin-emu`.
