From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.random-user-agent: remove
Date: Fri, 17 Oct 2025 17:38:27 +0000
Message-ID: <452990.c3416490849@nixpkgs.nixlore.dev>
In-Reply-To: <452990@nixpkgs.nixlore.dev>
References: <452990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452990#issuecomment-3416490849
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's fine to put multiple packages in a PR and it's the usual way of working. Each PR should pass the automated checks.

Regarding `conkeyscan`:
1. It's not being used by anything else, it stands alone.
2. @fabaff added the derivation originally and is the current maintainer. (`maintainers = with lib.maintainers; [ fab ];`) He will know whether it should be removed. 

I would add `fake-useragent` for now and let @fabaff decide whether the whole package should be removed.
