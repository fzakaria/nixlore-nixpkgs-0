From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starship: 1.24.2 -> 1.25.0
Date: Fri, 24 Apr 2026 13:28:34 +0000
Message-ID: <511147.c4313550586@nixpkgs.nixlore.dev>
In-Reply-To: <511147@nixpkgs.nixlore.dev>
References: <511147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511147#issuecomment-4313550586
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a bit of troubleshooting of this, and it appears fish doesn't like the environment this expect test runs in. It hangs and then prints something about the terminal being wrong.

I've tested this locally in my fish shell, and it works as expected.
