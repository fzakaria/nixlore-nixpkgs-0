From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sphinx-prompt: relax unnecessary deps
Date: Tue, 07 Oct 2025 23:40:59 +0000
Message-ID: <449558.c3379046010@nixpkgs.nixlore.dev>
In-Reply-To: <449558@nixpkgs.nixlore.dev>
References: <449558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449558#issuecomment-3379046010
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was apparently fixed in a PR after this one, #449564. But I've gone ahead and relaxed the remaining unecessary deps for this package. It seems silly to potentially fail on them, and I have a vested interest in this package not failing as it's a dep for incus. :)
