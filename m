From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: remove unneeded jailbreaks
Date: Mon, 26 Jan 2026 13:58:32 +0000
Message-ID: <482411.c3799755366@nixpkgs.nixlore.dev>
In-Reply-To: <482411@nixpkgs.nixlore.dev>
References: <482411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482411#issuecomment-3799755366
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we want to run nixpkgs-review here? Removing these jailbreaks technically triggers rebuild of all packages depending on any of these, but jailbreak can only affect whether the targeted package builds or not right?
