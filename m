From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stylance-cli: 0.7.1 -> 0.7.2
Date: Mon, 24 Nov 2025 07:54:49 +0000
Message-ID: <464450.c3569380490@nixpkgs.nixlore.dev>
In-Reply-To: <464450@nixpkgs.nixlore.dev>
References: <464450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464450#issuecomment-3569380490
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this change the `--watch` mode doesn't work properly anymore. It keeps rerunning continuously when it's not supposed to. I will test if this is only a problem with the nix package.
