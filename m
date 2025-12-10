From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: prune node_modules
Date: Wed, 10 Dec 2025 17:05:21 +0000
Message-ID: <469568.c3638092969@nixpkgs.nixlore.dev>
In-Reply-To: <469568@nixpkgs.nixlore.dev>
References: <469568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469568#issuecomment-3638092969
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Mastodon Docker image also uses this command, but they don't delete the `node_modules` folder.

https://github.com/mastodon/mastodon/blob/c42b9f69963b9d62e850a64361a76f15e1d4fd99/Dockerfile#L294
