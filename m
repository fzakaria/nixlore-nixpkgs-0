From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] top-level: fix package set variants inside NixOS configurations
Date: Tue, 11 Aug 2026 14:21:53 +0000
Message-ID: <550890.c5254436635@nixpkgs.nixlore.dev>
In-Reply-To: <550890@nixpkgs.nixlore.dev>
References: <550890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550890#issuecomment-5254436635
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, the error appear with this PR and the original one(s), which is why I'm asking before it get merged...

There is nothing to land currently `_configDefinitions` does not exist in master. Tests to prevent this from happening in a future PR are queued up in https://github.com/NixOS/nixpkgs/pull/551178
