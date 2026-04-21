From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.11] phpunit: 12.4.3 -> 12.5.8
Date: Tue, 21 Apr 2026 01:07:56 +0000
Message-ID: <511940.c4285251211@nixpkgs.nixlore.dev>
In-Reply-To: <511940@nixpkgs.nixlore.dev>
References: <511940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511940#issuecomment-4285251211
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hash difference is expected due to changes to buildComposerProject2 on master. (Verifying would be appreciated though, just make sure that you're not using WSL.)
