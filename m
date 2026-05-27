From: "AdrielVelazquez" <AdrielVelazquez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antigravity-cli: Update to 1.0.3 and adding additonal maintainer
Date: Wed, 27 May 2026 16:13:52 +0000
Message-ID: <524900.c4556386314@nixpkgs.nixlore.dev>
In-Reply-To: <524900@nixpkgs.nixlore.dev>
References: <524900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524900#issuecomment-4556386314
X-GitHub-Login: AdrielVelazquez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @AdrielVelazquez Pardon me if I'm mistaken but in this version will the update script automatically discover the new download urls once Google updates the binary?

No it wouldn't, and it shouldn't. 

You don't want the version to change within the same commit hash in nixpkgs. That makes the builds unpredictable. Another reason to not use the auto-updater URL, but just the direct tar.
