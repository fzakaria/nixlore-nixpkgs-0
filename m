From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linphonePackages.bc-mbedtls: fix build with gcc15
Date: Fri, 12 Dec 2025 09:03:42 +0000
Message-ID: <469607.r3570948851@nixpkgs.nixlore.dev>
In-Reply-To: <469607@nixpkgs.nixlore.dev>
References: <469607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469607#pullrequestreview-3570948851
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. As for the other build failures, ~~it seems their gitlab recently introduced some sort of throttling~~ actually nvm, looks like it's just slow; I had to rebuild a handful of times on my machine as well in order to get it to work.

I'll see if there's something that can be done about fetching the source; Linphone 6.0 onwards doesn't use submodules anymore so there's that at least.

Reviewed-by: Naxdy <Naxdy@users.noreply.github.com>
