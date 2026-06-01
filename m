From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debian-devscripts: 2.26.8 -> 2.26.16
Date: Mon, 01 Jun 2026 06:08:32 +0000
Message-ID: <523869.c4589992083@nixpkgs.nixlore.dev>
In-Reply-To: <523869@nixpkgs.nixlore.dev>
References: <523869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523869#issuecomment-4589992083
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c indeed python-magic depends on `file` and the latest `file` version bump has caused issues with `python-magic`. However I'm not a maintainer of `python-magic`, and it might benefit from updating it to latest commit hash, as it hasn't had a release since June 2022.
