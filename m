From: "redbeardymcgee" <redbeardymcgee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/sunshine: bugs and settings limitations
Date: Thu, 25 Dec 2025 16:33:41 +0000
Message-ID: <433058.c3691587396@nixpkgs.nixlore.dev>
In-Reply-To: <433058@nixpkgs.nixlore.dev>
References: <433058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433058#issuecomment-3691587396
X-GitHub-Login: redbeardymcgee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's probably a malformed config, even though you didn't change anything. Something upstream may have changed out from under you. Try minimizing your config to the smallest possible working example, then add in a new setting 1 by 1 until you trigger the crash again. I had to do that a couple dozen times to understand that it refuses to take my `way-displays` command without wrapping it in `sh -c`.
