From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xtb: init at 6.7.1
Date: Wed, 17 Jun 2026 06:58:10 +0000
Message-ID: <530405.c4726954138@nixpkgs.nixlore.dev>
In-Reply-To: <530405@nixpkgs.nixlore.dev>
References: <530405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530405#issuecomment-4726954138
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took the opportunity to have a look into the CP2K and updates of the Grimme packages. Updating them all together along with some CMake fixes allowed me to update everything in one batch to the latest releases, which in turn should save you from doing the version overrides here. 

See https://github.com/NixOS/nixpkgs/pull/532430
