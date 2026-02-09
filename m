From: "numbleroot" <numbleroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrra: init at 0.9.3
Date: Mon, 09 Feb 2026 20:29:36 +0000
Message-ID: <485430.c3873681662@nixpkgs.nixlore.dev>
In-Reply-To: <485430@nixpkgs.nixlore.dev>
References: <485430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485430#issuecomment-3873681662
X-GitHub-Login: numbleroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the review @Bot-wxt1221.

I've split the commits such that the `maintainer-list.nix` file is updated as the first commit while the second commit adds the `pyrra` package to the repository. I moved everything inside the `let ... in` part of `package.nix` to the recursive set for `buildGoModule`, as you suggested.

Would you mind checking if the PR can be merged with these changes applied?

Thanks in advance.
