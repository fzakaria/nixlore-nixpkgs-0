From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook: 0.5.2 -> 0.5.3
Date: Sat, 23 May 2026 13:28:47 +0000
Message-ID: <522150.c4525496531@nixpkgs.nixlore.dev>
In-Reply-To: <522150@nixpkgs.nixlore.dev>
References: <522150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522150#issuecomment-4525496531
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sadly causes too much rebuilds since mdbook was added as a dependency to wayland in the last staging cycle, which was not reflected in the rebuild labels of this PR.
