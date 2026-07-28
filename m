From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninjabrain-bot: fix mvnHash
Date: Tue, 28 Jul 2026 01:37:25 +0000
Message-ID: <546512.c5098881994@nixpkgs.nixlore.dev>
In-Reply-To: <546512@nixpkgs.nixlore.dev>
References: <546512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546512#issuecomment-5098881994
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Release hasn't changed in four months. Maybe the hash just wasn't updated locally after a bump?

Release seems to be unchanged. This could've been an error on the human side - `fetchFromGitHub` has a frustrating footgun where the URL isn't factored into the final hash. This means that if you have the previous release cached in your local /nix/store, it can look like the build succeeds.

Anyways, build passes on my end.
