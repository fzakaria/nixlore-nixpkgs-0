From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 2.6.4 -> 2.8.2
Date: Mon, 16 Feb 2026 16:50:46 +0000
Message-ID: <490983.c3909540242@nixpkgs.nixlore.dev>
In-Reply-To: <490983@nixpkgs.nixlore.dev>
References: <490983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490983#issuecomment-3909540242
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The update script unfortunately didn't pick up on either 2.8.x or 2.7.x because if there is a patch release for an older minor version branch with a newer date, this is considered "latest" and the higher version numbers are ignored.

I see and didn't know about it. Instead of getting the "latest" version, can we filter for the highest version number that is not a pre-release in the update script? Otherwise we'd get downgrade PRs from the update bot.
