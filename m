From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pystemd
Date: Thu, 05 Mar 2026 08:49:45 +0000
Message-ID: <496811.c4003384565@nixpkgs.nixlore.dev>
In-Reply-To: <496811@nixpkgs.nixlore.dev>
References: <496811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496811#issuecomment-4003384565
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting cdf2296ce4e8c576b4a715d2c267af3700d6308c on top of master, which landed in https://github.com/NixOS/nixpkgs/pull/482364 restores the build.

@mweinelt, did you test that build?
