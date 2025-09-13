From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-badger: init at 1.2.0
Date: Sat, 13 Sep 2025 04:00:27 +0000
Message-ID: <436769.c3287513939@nixpkgs.nixlore.dev>
In-Reply-To: <436769@nixpkgs.nixlore.dev>
References: <436769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436769#issuecomment-3287513939
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, regarding the package set, I'm not particularly opposed to that, but I would prefer if `fosrl-badger` specifically is in the top-level of `pkgs`, in order to simplify the definition of the `services.badger.package` option in the future refactor of the Pangolin module.
