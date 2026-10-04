From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paseo: package size and failing daemon command
Date: Sun, 04 Oct 2026 13:22:50 +0000
Message-ID: <570078.c5980417672@nixpkgs.nixlore.dev>
In-Reply-To: <570078@nixpkgs.nixlore.dev>
References: <570078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570078#issuecomment-5980417672
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the `paseo daemon start` command does indeed fail. I had not tried that, but the package here follows the packaging of upstream which creates `bin/paseo-server`. Have you tried using this command to start the daemon?
