From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build(deps): bump actions/create-github-app-token from 2.0.6 to 2.1.0
Date: Mon, 11 Aug 2025 15:31:07 +0000
Message-ID: <432840.r3106434222@nixpkgs.nixlore.dev>
In-Reply-To: <432840@nixpkgs.nixlore.dev>
References: <432840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432840#pullrequestreview-3106434222
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Update LGTM, seems to be only dependencies as well.

We need to monitor a merge closely, because none of the CI jobs actually ran the new version properly.

The CI failure happens in this action, but also happens in all other Dependabot PRs, so unrelated to the new version.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
