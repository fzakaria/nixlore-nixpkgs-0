From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode: 1.1.41 -> 1.1.47
Date: Fri, 30 Jan 2026 22:29:17 +0000
Message-ID: <485439.c3826102901@nixpkgs.nixlore.dev>
In-Reply-To: <485439@nixpkgs.nixlore.dev>
References: <485439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485439#issuecomment-3826102901
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The node lock file didn't seem to change between 1.1.45 and 1.1.47. I did compute the aarch64-linux hash to the same `sha256-zkinMkPR1hCBbB5BIuqozQZDpjX4eiFXjM6lpwUx1fM=` as you did @delafthi so added that as a conditional. This will obviously not work for the nix-update-script though...
