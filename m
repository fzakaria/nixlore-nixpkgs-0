From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] COSMIC stable 1.0.9
Date: Fri, 10 Apr 2026 02:21:25 +0000
Message-ID: <507804.c4219554195@nixpkgs.nixlore.dev>
In-Reply-To: <507804@nixpkgs.nixlore.dev>
References: <507804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507804#issuecomment-4219554195
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, not only that, but we also need to perform some cleanup on dependencies as well (removing `libpulse` from `cosmic-settings-daemon`, etc). I was hoping we could do that after 26.05 has been released.

During a release cycle, things are a bit chaotic and I want to introduce one change at a time to weed out any issues other people might face from said change.
