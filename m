From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peazip: keep system backends when configuration is incomplete
Date: Fri, 09 Oct 2026 14:51:18 +0000
Message-ID: <560192.r5471666326@nixpkgs.nixlore.dev>
In-Reply-To: <560192@nixpkgs.nixlore.dev>
References: <560192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560192#pullrequestreview-5471666326
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think we need to set the compression and archiving backends conditionally. Also, a whole python script is likely overkill and adds an unnescessary dependency.

I demand that you explain your code yourself.
Consider whether you are complying with [the Automation policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).
