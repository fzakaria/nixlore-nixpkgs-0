From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-berry-fetchers: Allow impure env vars
Date: Thu, 21 May 2026 20:56:21 +0000
Message-ID: <522626.c4512702845@nixpkgs.nixlore.dev>
In-Reply-To: <522626@nixpkgs.nixlore.dev>
References: <522626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522626#issuecomment-4512702845
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yarn-berry-fetcher currently doesn't support `HTTP_PROXY` yet, (see [issue](https://cyberchaos.dev/yuka/yarn-berry-fetcher/-/work_items/3)), but once it does this also necessary. 

It's correct to add this for all fetchers. Can you check if passing custom ca certificate roots already works as expected with that?
