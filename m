From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] okapi-ed: init at 0.4.1
Date: Tue, 14 Apr 2026 18:32:37 +0000
Message-ID: <505206.r4108278942@nixpkgs.nixlore.dev>
In-Reply-To: <505206@nixpkgs.nixlore.dev>
References: <505206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505206#pullrequestreview-4108278942
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My feedback now that the form is correct:

1. This PR must have 2 commits, in order:
  - One commit to add you as maintainer: `maintainers: add toelke`
  - One commit to add okapi

2. Please try to see if you can add a `versionCheckHook` to have an immediate runtime test upon building.
