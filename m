From: "vkraven" <vkraven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-webui: doesn't work anymore
Date: Sat, 02 Aug 2025 19:26:06 +0000
Message-ID: <430433.c3146683267@nixpkgs.nixlore.dev>
In-Reply-To: <430433@nixpkgs.nixlore.dev>
References: <430433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430433#issuecomment-3146683267
X-GitHub-Login: vkraven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I experienced this too (full data loss plus sqlite complaining that the db is read only). Looks like `/var/lib/private/open-webui/webui.db` got wiped.
