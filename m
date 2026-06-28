From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdrive: init at 4.0.4
Date: Sun, 28 Jun 2026 12:03:53 +0000
Message-ID: <536261.c4826030698@nixpkgs.nixlore.dev>
In-Reply-To: <536261@nixpkgs.nixlore.dev>
References: <536261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536261#issuecomment-4826030698
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know why but kDrive is now appearing twice on my app launcher

Yes, this is because with the new authentication flow, IIRC they dynamically create a desktop file in your home directory with a configuration suitable to handle the browser login flow. I should have some time tonight to look further into this. I'll let you know.

> We should also rename `kDrive` to `kdrive` to follow the naming conventions of Nixpkgs.

If you're talking about the binary name, IMO this is not a good idea. Upstream calls it this way, we should comply and not mutate the binary name.
