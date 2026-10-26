From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pcre: drop
Date: Mon, 26 Oct 2026 00:12:27 +0000
Message-ID: <578893.c6405336340@nixpkgs.nixlore.dev>
In-Reply-To: <578893@nixpkgs.nixlore.dev>
References: <578893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578893#issuecomment-6405336340
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I think this PR has nothing to with the breakage. Our script is just broken on master.

Another candidate is #554512 which at least also broke the script for lix.

The workaround for now is to just run `regenerate-hackage-packages.sh --fast` that or rather just drop the change to the transitive-broken list.
