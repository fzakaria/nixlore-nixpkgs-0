From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infat: 3.0.3 -> 3.1.2
Date: Fri, 29 May 2026 05:52:35 +0000
Message-ID: <525410.r4386971331@nixpkgs.nixlore.dev>
In-Reply-To: <525410@nixpkgs.nixlore.dev>
References: <525410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525410#pullrequestreview-4386971331
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the PR! I'm fine with disabling the check for now, but I'd prefer to only set the boolean to false while keeping the other two lines in the files to make it easier to re-enable in a future update.
