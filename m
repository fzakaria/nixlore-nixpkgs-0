From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jmeter: fix html generation + install check phase
Date: Fri, 05 Dec 2025 18:18:29 +0000
Message-ID: <460981.c3618005074@nixpkgs.nixlore.dev>
In-Reply-To: <460981@nixpkgs.nixlore.dev>
References: <460981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460981#issuecomment-3618005074
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, this is interesting. I actually found an issue about it, and a fix was pushed, but no release has been made since then. But since we don't actually compile jmeter, we pull in the jar file, we can't pull in the patch.

Here's the issue: https://github.com/apache/jmeter/issues/6357
