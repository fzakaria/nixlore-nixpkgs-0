From: "shr3yas-k" <shr3yas-k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minion: fix JavaFX NoClassDefFoundError on launch
Date: Wed, 12 Aug 2026 13:50:43 +0000
Message-ID: <539572.c5267719079@nixpkgs.nixlore.dev>
In-Reply-To: <539572@nixpkgs.nixlore.dev>
References: <539572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539572#issuecomment-5267719079
X-GitHub-Login: shr3yas-k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the mess above, The merge conflict was pretty simple but when I tried resolving conflicts on Github itself, it would not go through the lint checks. And when I tried to resolve the merge conflicts locally, I couldn't because I actually had the repo cloned with --depth = 1. I was not able to fetch/ pull. So the above force pushes were basically me retrying. I realised later that it could be because of the shallow clone. So yeah, I set it up locally again with the newest commit from nixpkgs and all is fine now. I'll set up a blobless clone for any further work.

TL;DR I didn't change anything except the maintainer.nix file to resolve the merge conflict.
