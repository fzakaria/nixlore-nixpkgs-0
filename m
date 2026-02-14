From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cardinal: fix carla-based modules
Date: Sat, 14 Feb 2026 21:57:31 +0000
Message-ID: <490080.c3902611837@nixpkgs.nixlore.dev>
In-Reply-To: <490080@nixpkgs.nixlore.dev>
References: <490080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490080#issuecomment-3902611837
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By graph view, do you mean the Patchbay?

Yeah, that's it.

> That seems to work in the standalone, but not in the plugin version, though I'm not sure I'm using it right.

It should work just like the standalone version (you load plugins and connect them together), with the only difference being that instead of seeing all of pipewire in the graph view, you see the inputs and outputs that the DAW exposes to Carla.
