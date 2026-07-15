From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haproxy: 3.4.1 -> 3.4.2
Date: Wed, 15 Jul 2026 15:55:19 +0000
Message-ID: <541355.r4705868815@nixpkgs.nixlore.dev>
In-Reply-To: <541355@nixpkgs.nixlore.dev>
References: <541355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541355#pullrequestreview-4705868815
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Caution
>
> A test defined in passthru.tests did not pass.

There seems to have been a regression in the testing framework on the master branch. Rebasing this PR onto latest master fixed it.

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>
