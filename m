From: "abus-sh" <abus-sh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-minimal-versions: init at 0.1.37
Date: Wed, 30 Sep 2026 20:17:41 +0000
Message-ID: <561567.r5371510248@nixpkgs.nixlore.dev>
In-Reply-To: <561567@nixpkgs.nixlore.dev>
References: <561567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561567#pullrequestreview-5371510248
X-GitHub-Login: abus-sh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for packaging this! I noticed that cargo-hack isn't a runtime dependency of this derivation, so cargo-minimal-versions fails at runtime if it isn't separately installed. IMO, it should be added as a runtime dependency to handle that case. Other than that, looks good to me!
