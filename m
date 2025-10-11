From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.openssh: fix build
Date: Sat, 11 Oct 2025 03:12:17 +0000
Message-ID: <450865.c3392844065@nixpkgs.nixlore.dev>
In-Reply-To: <450865@nixpkgs.nixlore.dev>
References: <450865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450865#issuecomment-3392844065
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64 is broken because of `pie` hardening. I could drop it here but since staging is fixing it [here](https://github.com/NixOS/nixpkgs/pull/449771/files#diff-052b5c96818e738eebe85a5b54a4bc08defaf604f70c43807854f33df318b4b2) it's probably better to leave it untouched to avoid a risk of unnecessary conflicts on merge.
