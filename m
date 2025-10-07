From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] amazon-ec2-utils: replace `util-linux` with `util-linuxMinimal`
Date: Tue, 07 Oct 2025 11:37:52 +0000
Message-ID: <441974.c3376497754@nixpkgs.nixlore.dev>
In-Reply-To: <441974@nixpkgs.nixlore.dev>
References: <441974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441974#issuecomment-3376497754
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed at NixCon. I see little point in this as util-linux always gets pulled into NixOS.  I'd like to see a more holistic proposal on why we want this as so far the Modus operandi of nixpkgs has been that by default things get built against the most featureful version of a package unless there is a reason not to for bootstrapping.
