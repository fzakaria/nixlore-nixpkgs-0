From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitSVN: `error: git-svn died of signal 11`
Date: Thu, 21 May 2026 06:32:31 +0000
Message-ID: <522316.c4505413755@nixpkgs.nixlore.dev>
In-Reply-To: <522316@nixpkgs.nixlore.dev>
References: <522316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522316#issuecomment-4505413755
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can readily reproduce this. I've `git bisect`ed as far as narrowing the failure to bring introduced to the main branch in 9cadaf6932b7c926e468f777549d57f04a7212da.
