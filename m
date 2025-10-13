From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teeworlds: fix for CMake v4
Date: Mon, 13 Oct 2025 07:46:34 +0000
Message-ID: <449899.c3396265740@nixpkgs.nixlore.dev>
In-Reply-To: <449899@nixpkgs.nixlore.dev>
References: <449899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449899#issuecomment-3396265740
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason why we can't `fetchpatch2` [teeworlds/teeworlds@23f3351](https://github.com/teeworlds/teeworlds/commit/23f33517b4b0621253862b559f6ed0cd0146bae2) directly? I'm asking because I'm slightly concerned that we're not applying all the changes in that PR.

My initial guess was that this commit would be too big to have a chance of clealy applying. I was wrong :)
