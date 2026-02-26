From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.prana-api-client: init at 0.12.0
Date: Thu, 26 Feb 2026 19:33:07 +0000
Message-ID: <494434.c3968755448@nixpkgs.nixlore.dev>
In-Reply-To: <494434@nixpkgs.nixlore.dev>
References: <494434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494434#issuecomment-3968755448
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

home assistant tests are failing due to an incorrect import of `dataclass` in the component. Fixed upstream:
- https://github.com/home-assistant/core/pull/163379/changes/66e0bb664b43b5e9295a3b8803a958a16e571410#diff-a425ef2da42b83a975969dc8c429fa4f60e9ec003d12707249cc79c1fe764d47
- https://github.com/home-assistant/core/pull/163379#discussion_r2823232444
