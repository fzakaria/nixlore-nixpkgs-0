From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: numworks-udev-rules: cannot update a numworks calculator despite being installed
Date: Sun, 10 Aug 2025 07:05:30 +0000
Message-ID: <432277.c3172423752@nixpkgs.nixlore.dev>
In-Reply-To: <432277@nixpkgs.nixlore.dev>
References: <432277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432277#issuecomment-3172423752
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is insufficient for packages that require `udev` rules. Please add it to `services.udev.packages` as well.

I'm closing this issue, since it's caused by user error.
