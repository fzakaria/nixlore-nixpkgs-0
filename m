From: "mse63" <mse63@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keyd 2.5.0 -> 2.6.0
Date: Sat, 27 Dec 2025 04:34:20 +0000
Message-ID: <474495.c3693663904@nixpkgs.nixlore.dev>
In-Reply-To: <474495@nixpkgs.nixlore.dev>
References: <474495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474495#issuecomment-3693663904
X-GitHub-Login: mse63
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see now that this is a partial duplicate of https://github.com/NixOS/nixpkgs/pull/472863 , which is my just desert for not checking open pull requests before doing it myself.

I did figure out the hardening for `CapabilityBoundingSet` in the service, though, so I could close this, wait for https://github.com/NixOS/nixpkgs/pull/472863 to merge, then open a separate pull request for that, or I could open a pull-request to re-add the hardening on the branch for that pull request.

I'll leave this to the discretion of @alfarelcynthesis
