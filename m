From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: add aliases for packages that have been renamed on unstable
Date: Thu, 02 Apr 2026 18:23:46 +0000
Message-ID: <494418.c4179652655@nixpkgs.nixlore.dev>
In-Reply-To: <494418@nixpkgs.nixlore.dev>
References: <494418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494418#issuecomment-4179652655
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this is a hotfix for the stable branch since unstable already got the warnings? In the future, I think the better/easier way is to make the deprecation in two PRs on unstable, and if the PRs are made within one release cycle, backport the first PR to stable (before the 2nd PR hits unstable).
