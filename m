From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] watchman: 2026.01.19.00 -> 2026.03.16.00
Date: Wed, 18 Mar 2026 12:23:10 +0000
Message-ID: <499286.c4082126838@nixpkgs.nixlore.dev>
In-Reply-To: <499286@nixpkgs.nixlore.dev>
References: <499286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499286#issuecomment-4082126838
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64 builds for folly failed, the memset/memcpy patch will have to be ported for the new version. Failing to link at `[1014/1067]` is a pain though.
