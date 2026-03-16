From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.fetchNupkg: neutralize avalonia.buildservices
Date: Mon, 16 Mar 2026 20:26:36 +0000
Message-ID: <500497.c4070397636@nixpkgs.nixlore.dev>
In-Reply-To: <500497@nixpkgs.nixlore.dev>
References: <500497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500497#issuecomment-4070397636
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought about doing this before, but it looks like they actually publish the source for this package now?  Maybe we could instead just set `AVALONIA_TELEMETRY_OPTOUT` in sandboxed builds.

It feels a little opinionated to nuke it globally in this way.
