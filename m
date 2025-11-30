From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: stremio
Date: Sun, 30 Nov 2025 20:48:30 +0000
Message-ID: <437992.c3593349724@nixpkgs.nixlore.dev>
In-Reply-To: <437992@nixpkgs.nixlore.dev>
References: <437992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437992#issuecomment-3593349724
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible to create a PR for it?

Sorry, but in my opinion it's not the right time to get this into nixpkgs. Reasoning being that upstream is currently in a volatile state. When I commented 3 days ago, the latest master was on a gtk4 / webkit2 based rewrite, however a few hours later was reverted back to its winit / cef implementation. We should wait until upstream has become a bit more stable before packaging in it any official state. You're free to continue using the packages I've provided though.
