From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] actions for staging branchoff: release-notes 26.05 init and periodic-merge
Date: Fri, 14 Nov 2025 11:25:08 +0000
Message-ID: <461526.c3532286506@nixpkgs.nixlore.dev>
In-Reply-To: <461526@nixpkgs.nixlore.dev>
References: <461526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461526#issuecomment-3532286506
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, `staging-nixos` doesn't have a backport flow. But we need to add to `.github/labeler-no-sync.yml`, so that changes to CI stuff are backported to both stable branches.

Edit: And from the same file, the backport label must be *removed* on the stable branch after-branch off, so that we're not getting duplicates.
