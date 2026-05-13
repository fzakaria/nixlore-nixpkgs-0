From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocketbase: 0.37.3 -> 0.37.4
Date: Wed, 13 May 2026 19:03:45 +0000
Message-ID: <513955.c4444367457@nixpkgs.nixlore.dev>
In-Reply-To: <513955@nixpkgs.nixlore.dev>
References: <513955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513955#issuecomment-4444367457
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I followed the suggestion to port the earliest patched version but maybe we want to backprt 0.37.5 if we're already on it :D

You can only backport changes on a commit (/ PR) level. The stable branch is currently on `0.33.0` so you can't apply the `0.37.3 -> 0.37.4` patch on top of it directly. You'd have to backport every PR manually. Since there were some migrations to `finalAttrs` which requires us to do some manual intervention anyway so I bundled everything together in #519881.
