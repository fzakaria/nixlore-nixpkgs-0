From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anyrun-provider: init at 25.12.0; anyrun: 25.9.3 -> 25.12.0
Date: Thu, 04 Dec 2025 04:41:27 +0000
Message-ID: <467720.r3538035707@nixpkgs.nixlore.dev>
In-Reply-To: <467720@nixpkgs.nixlore.dev>
References: <467720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467720#pullrequestreview-3538035707
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Fyi I've added a mechanism to sync anyrun and the provider using anyrun's passthru in the HM module.~~

~~This is a little hacky obviously but by defaulting to anyrun.passthru.anyrun-provider in settings we can handle mismatches more explicitly. Which is to say perhaps we can expose anyrun-provider in the Nixpkgs package as well so that it is compatible with the in-repo HM module for Anyrun.~~

Edit: I was looking at the wrong diff, disregard :/
