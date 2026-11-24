From: "ianbmacdonald" <ianbmacdonald@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemonade: drop maintainerless package.
Date: Tue, 24 Nov 2026 19:28:03 +0000
Message-ID: <592331.c7142137573@nixpkgs.nixlore.dev>
In-Reply-To: <592331@nixpkgs.nixlore.dev>
References: <592331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592331#issuecomment-7142137573
X-GitHub-Login: ianbmacdonald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream at repos, maintained by lemonade use `lemonade-server` ;  I would think any deparature might invite future collisions;  there is an embedded package, so I might steer away from `sdk` to avoid confusion, and for the main package `amd-` might be heavy for a community driven, amd sponsored package.
