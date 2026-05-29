From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sherlock: Command Injection via pull_request_target in validate_modified_targets.yml
Date: Fri, 29 May 2026 04:54:42 +0000
Message-ID: <525288.c4570754808@nixpkgs.nixlore.dev>
In-Reply-To: <525288@nixpkgs.nixlore.dev>
References: <525288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525288#issuecomment-4570754808
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think correct response to this issue is to take no actions(or update to current HEAD just in case?):

It only affects running GitHub Actions. We do not run upstream's GitHub Actions, we run our own GitHub Actions which is unaffected though in the course of running our action we run pytest against upstream's GitRepo as is so technically contains vulnerable workflows?
