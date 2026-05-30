From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move to by-name part 5
Date: Sat, 30 May 2026 19:00:52 +0000
Message-ID: <522673.c4583953111@nixpkgs.nixlore.dev>
In-Reply-To: <522673@nixpkgs.nixlore.dev>
References: <522673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522673#issuecomment-4583953111
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rebuild of subsurface is due to `libsForQt5.grantlee` being replaced with `grantlee`. But in fact, the two are the same, simply packaged twice...
