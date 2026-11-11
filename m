From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ca: set {NIX_,}SSL_CERT_FILE
Date: Wed, 11 Nov 2026 13:18:36 +0000
Message-ID: <578494.c6796889467@nixpkgs.nixlore.dev>
In-Reply-To: <578494@nixpkgs.nixlore.dev>
References: <578494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578494#issuecomment-6796889467
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add some color: I was looking at a similar change in nix-darwin: https://github.com/nix-darwin/nix-darwin/pull/1881 and there's a similar Darwin specific change in home-manager in review: https://github.com/nix-community/home-manager/pull/10112

In my change, I'm trying to retain a user setting if it's explicitly set. Not sure if it applies here, but something to consider. 

@khaneliman with this PR in mind, does Home Manager need to adjust its systemd integration too?
