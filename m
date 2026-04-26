From: "RowanTL" <RowanTL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: manim-slides: presentation not working
Date: Sun, 26 Apr 2026 23:53:55 +0000
Message-ID: <440756.c4323343057@nixpkgs.nixlore.dev>
In-Reply-To: <440756@nixpkgs.nixlore.dev>
References: <440756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440756#issuecomment-4323343057
X-GitHub-Login: RowanTL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Came across this issue when trying to fix `qtpy.QtBindingsNotFoundError: No Qt bindings could be found` as raised in the last comment.

For somebody looking at this in the future and wanting to save hours of work, I'd thought I'd share my solution (after torturing Gemini). My setup involves using uv to provide the qt bindings, manimCE, and manim-slides. 

[My flake.nix behemoth](https://github.com/RowanTL/manim-projects/blob/f736481d1a4e6425b74f3d48a674e2258937f3ec/flake.nix)

Still new to nix.
