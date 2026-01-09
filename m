From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] part-db: 1.14.5 -> 2.4.0
Date: Fri, 09 Jan 2026 14:25:47 +0000
Message-ID: <478418.c3729125434@nixpkgs.nixlore.dev>
In-Reply-To: <478418@nixpkgs.nixlore.dev>
References: <478418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478418#issuecomment-3729125434
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Main issues are:
- flags aren't properly passed `composerNoDev`, `composerNoPlugins`, and `composerNoScripts`
- install_paths aren't copied, but it doesn't apply for this package
