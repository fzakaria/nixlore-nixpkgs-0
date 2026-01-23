From: "giggio" <giggio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create fetcher `fetchFromCodeberg`
Date: Fri, 23 Jan 2026 12:50:13 +0000
Message-ID: <482855.c3790095919@nixpkgs.nixlore.dev>
In-Reply-To: <482855@nixpkgs.nixlore.dev>
References: <482855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482855#issuecomment-3790095919
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `fetchFromGitea` is just `fetchFromGithub` with the domain overriden. So it shouldn't exist either, right? It is the same logic.
Codeberg's popularity has been growing.
But it is a good question, are we going to have a `fetchFrom...` every new forge that shows up?

https://github.com/NixOS/nixpkgs/blob/d2d411eb82a35dd39a6a4747f3a6a9e0d7cba134/pkgs/build-support/fetchgitea/default.nix#L1-L9
