From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.109.1 -> 0.110.0
Date: Wed, 21 Jan 2026 07:49:15 +0000
Message-ID: <481226.c3776636767@nixpkgs.nixlore.dev>
In-Reply-To: <481226@nixpkgs.nixlore.dev>
References: <481226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481226#issuecomment-3776636767
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to use the opportunity to rise the question, what is keeping us from moving `nushell` from `pkgs/shells` to `pkgs/by-name`? It might probably worth it's own discussion and PR if the `pkgs/shells` dir might be worth getting dissolved at all, as it only contains `bash`, `fish` and `nushell` but no other shell.
And nushell would be tremendously helpful to become mergable by bot imo. 

Edit: moved extended comment to its own comment.
