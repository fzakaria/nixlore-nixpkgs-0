From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging-next] python3Packages.cmd2: 3.1.0 -> 3.2.1; python3Packages.rich: 14.2.0 -> 14.3.3
Date: Sat, 21 Feb 2026 20:45:13 +0000
Message-ID: <492830.c3939446646@nixpkgs.nixlore.dev>
In-Reply-To: <492830@nixpkgs.nixlore.dev>
References: <492830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492830#issuecomment-3939446646
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait: this doesn't work because it duplicates packages in dependents' closures, if they rely on `rich` too. Back to the rebuild-y way, we'll see if it's deemed acceptable (or if there's a trick I'm not aware of).
