From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jq: Missing runtime type checks for _strindices lead to crash and limited memory disclosure
Date: Tue, 14 Apr 2026 15:21:41 +0000
Message-ID: <509930.c4245079093@nixpkgs.nixlore.dev>
In-Reply-To: <509930@nixpkgs.nixlore.dev>
References: <509930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509930#issuecomment-4245079093
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The vulnerable commit https://github.com/jqlang/jq/commit/69785bf77f86e2ea1b4a20ca86775916889e91c9 is not part of any released version, so it doesn't look like this one affects us.
