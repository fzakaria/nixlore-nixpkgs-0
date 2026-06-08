From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anytype: 0.54.11 -> 0.55.5
Date: Mon, 08 Jun 2026 17:05:11 +0000
Message-ID: <520906.c4651428830@nixpkgs.nixlore.dev>
In-Reply-To: <520906@nixpkgs.nixlore.dev>
References: <520906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520906#issuecomment-4651428830
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also FYI about the auto-merge - during the update rn, I noticed the node_modules hash isn't handled by the update script. I added a TODO note as to not block this PR, but we should fix that if we want to have it auto-update.
