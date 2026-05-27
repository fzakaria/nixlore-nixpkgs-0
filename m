From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] erlang: 27.3.4.11 -> 27.3.4.12, 28.5 -> 28.5.0.1, 29.0 -> 29.0.1
Date: Wed, 27 May 2026 19:14:36 +0000
Message-ID: <524836.c4557868178@nixpkgs.nixlore.dev>
In-Reply-To: <524836@nixpkgs.nixlore.dev>
References: <524836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524836#issuecomment-4557868178
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's what I tried first. It shouldn't be checking for ex_doc at all because we don't build html docs. Fix https://github.com/NixOS/nixpkgs/pull/524970
