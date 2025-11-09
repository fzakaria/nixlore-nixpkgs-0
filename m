From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlsplitter: init at 0.2.0
Date: Sun, 09 Nov 2025 11:45:16 +0000
Message-ID: <459971.c3508051595@nixpkgs.nixlore.dev>
In-Reply-To: <459971@nixpkgs.nixlore.dev>
References: <459971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459971#issuecomment-3508051595
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bandithedoge Thanks for the review.
As for the repeated code: I too noticed this, but only after packaging all three.
I'm not sure yet how to best go about de-duplicating the code.
One snag is that the plugin type is sometimes capitalized, sometimes not and sometimes it has a " 2" suffix.

Ideally upstream would make a single repo that has all the others as submodules, like https://github.com/x42/x42-plugins
Would that ben an option, @zsliu98?
