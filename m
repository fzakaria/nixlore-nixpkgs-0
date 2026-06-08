From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: make testScript mergeable
Date: Mon, 08 Jun 2026 17:45:21 +0000
Message-ID: <516885.c4651770379@nixpkgs.nixlore.dev>
In-Reply-To: <516885@nixpkgs.nixlore.dev>
References: <516885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516885#issuecomment-4651770379
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @pkpbynum hmm i see the valid use cases for this, but at the same time it will be pretty random in what order the script snippets will be concatenated together.
To an extent where this is practially useless if not applied together with priorities. Not sure if this is really the best abstraction.
