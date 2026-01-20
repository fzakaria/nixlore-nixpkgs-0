From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chuck: 1.4.2.0 -> 1.5.5.6, refactor, move to pkgs/by-name
Date: Tue, 20 Jan 2026 21:30:03 +0000
Message-ID: <464301.r3684372674@nixpkgs.nixlore.dev>
In-Reply-To: <464301@nixpkgs.nixlore.dev>
References: <464301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464301#pullrequestreview-3684372674
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like Darwin is a no-go (apparently gcc isn't necessarily compatible with the framework headers.) You may want to mark this as broken on Darwin for now.
