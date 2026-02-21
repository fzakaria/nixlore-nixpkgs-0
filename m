From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdarr: init at 2.58.02
Date: Sat, 21 Feb 2026 08:35:13 +0000
Message-ID: <489388.c3938456428@nixpkgs.nixlore.dev>
In-Reply-To: <489388@nixpkgs.nixlore.dev>
References: <489388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489388#issuecomment-3938456428
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After doing a whole ton of testing today, I am pretty happy with this new format. I have also spent a ton of time and fixed a *very* annoying bug. The node and server now perfectly communicate, and I've minimised as much duplicated code as I can find.

~~I have unfortunately had to drop wrappers of the trays as they have a ton of hard-coded issues that we simply cannot work around. I'm thinking of just removing anything referencing the Tray tool during the postPatch phase and making it so that Tdarr on nixos is a cli tool only.~~

ignore that, after giving it a second shot I proceeded to fix it lol
