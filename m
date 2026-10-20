From: "utopiatopia" <utopiatopia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.9.0
Date: Tue, 20 Oct 2026 14:19:09 +0000
Message-ID: <557198.rc4326045272@nixpkgs.nixlore.dev>
In-Reply-To: <557198.rc4321208867@nixpkgs.nixlore.dev>
References: <557198@nixpkgs.nixlore.dev> <557198.rc4321208867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557198#discussion_r4326045272
X-GitHub-Login: utopiatopia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-drive-cli/update.sh b/pkgs/by-name/pr/proton-drive-cli/update.sh

> I think this comes from setting both `src.hash` and `nodeModules.outputHash` to the same fake hash.

I guess I found a side-case in nix-update then. Good to know.

> So I would still prefer relying on the nix-update script to make update.sh much simpler as pointed out by @PhiliPdB.

Not saying that you shouldn't. Noticed the same thing they noticed, and tried investigating ways to simplify it. Thought you shouldn't invoke nix-update inside an update script (infinite recursion). Again, at least I learned something; thank you.
