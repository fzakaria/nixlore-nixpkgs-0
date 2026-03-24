From: "savtrip" <savtrip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlitebrowser: add .app bundle for darwin
Date: Tue, 24 Mar 2026 13:28:59 +0000
Message-ID: <495064.c4118316117@nixpkgs.nixlore.dev>
In-Reply-To: <495064@nixpkgs.nixlore.dev>
References: <495064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495064#issuecomment-4118316117
X-GitHub-Login: savtrip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @thanegill, I had updated to the latest version of the package and noticed that the cli version of the app disappeared on macos due to the new patch you added here. I was thinking of raising another request to add it back but I was wondering how you are accessing you Applications folder in Nix? Are you symlinking your /Applications nix profile or is it automatically done in your local nix?
