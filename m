From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paseo: fix runtime packaging
Date: Sun, 04 Oct 2026 19:41:13 +0000
Message-ID: <569937.c5983683426@nixpkgs.nixlore.dev>
In-Reply-To: <569937@nixpkgs.nixlore.dev>
References: <569937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569937#issuecomment-5983683426
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After digging into this, these are indeed the correct fixes. The node-pty change removes the link to the npm-deps package in the runtime closure. The other does fix `paseo daemon start`. I would have accepted this if you could have explained it, but instead you pulled part of it out and then closed this and opened an issue.
