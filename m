From: "AdrielVelazquez" <AdrielVelazquez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antigravity-cli: Update to 1.0.3 and adding additonal maintainer
Date: Wed, 27 May 2026 17:38:04 +0000
Message-ID: <524900.c4557032105@nixpkgs.nixlore.dev>
In-Reply-To: <524900@nixpkgs.nixlore.dev>
References: <524900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524900#issuecomment-4557032105
X-GitHub-Login: AdrielVelazquez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol  you reviewed my PR last time. But this PR changes away from using the auto-updater URL which would auto-update the binary within the same commit hash. 

This switches it to a simple bash script since we only really need curl and tar, and updates the version.
