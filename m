From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [backport Release 26.05] openjdk{8,11,17,21,25}: security updates
Date: Wed, 18 Nov 2026 14:24:29 +0000
Message-ID: <589899.c6981376736@nixpkgs.nixlore.dev>
In-Reply-To: <589899@nixpkgs.nixlore.dev>
References: <589899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589899#issuecomment-6981376736
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just for clarity, there's no staging-next-26.05 right now, so staging-26.05 and staging-next-26.05 are functionally equivalent. the main question is whether this is acceptable/critical enough to go straight to release-26.05 or whether it needs to wait for staging-26.05 instead. (2000 linux-only rebuilds isn't too bad.)

it is also possible that the non-default versions can go to release-26.05 while the default versions go to staging-26.05, or something of the sort, depending on which versions are mass rebuilds.
