From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/athens: remove minio support
Date: Wed, 25 Feb 2026 08:33:08 +0000
Message-ID: <493931.c3957643287@nixpkgs.nixlore.dev>
In-Reply-To: <493931@nixpkgs.nixlore.dev>
References: <493931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493931#issuecomment-3957643287
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it worth mentioning this as a breaking change in release notes?

I've added mkRemovedOptionModule, which is required. Not sure it's worth putting this into the release notes, I think a combined note should be enough.
