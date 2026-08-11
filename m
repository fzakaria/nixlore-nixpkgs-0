From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/getty: remove dash from closure if autologinOnce is disabled
Date: Tue, 11 Aug 2026 20:49:50 +0000
Message-ID: <550137.c5258696015@nixpkgs.nixlore.dev>
In-Reply-To: <550137@nixpkgs.nixlore.dev>
References: <550137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550137#issuecomment-5258696015
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be in favor of making bashless -> shellless, but that probably is out of scope for this PR. I am willing to replace dash -> bash for agetty here if that is something we agree we should do. The script is trivial enough for the shell interpreter to not really matter at all, other than the extra runtime deps for dash being fetched.
