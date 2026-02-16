From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace `lib.trivial.version` with `lib.trivial.release`
Date: Mon, 16 Feb 2026 22:15:55 +0000
Message-ID: <490978.c3910726488@nixpkgs.nixlore.dev>
In-Reply-To: <490978@nixpkgs.nixlore.dev>
References: <490978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490978#issuecomment-3910726488
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using this will still mean that the version bump every 6 months will potentially have to go to `staging`, right? I think that might break the RM workflow; cc @NixOS/nixos-release-managers?
