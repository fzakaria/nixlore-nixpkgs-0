From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: All applications can't work with EGL since some update
Date: Sun, 24 Aug 2025 15:20:03 +0000
Message-ID: <436438.c3218183749@nixpkgs.nixlore.dev>
In-Reply-To: <436438@nixpkgs.nixlore.dev>
References: <436438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436438#issuecomment-3218183749
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then I think the best thing you can do at this point is `git bisect` nixpkgs until you discover the exact offending commit. I see nothing in the change span you mentioned that should be able to break things like this.
