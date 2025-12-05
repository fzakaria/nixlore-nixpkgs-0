From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] docker_29: init at 29.1.2
Date: Fri, 05 Dec 2025 22:27:29 +0000
Message-ID: <468198.c3618829094@nixpkgs.nixlore.dev>
In-Reply-To: <468198@nixpkgs.nixlore.dev>
References: <468198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468198#issuecomment-3618829094
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As small nitpicks, it would be better to split this pr into 2:
   This PR for:
     docker_29: init at 29.1.2 (per commit conventions: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions)
    docker: docker_28 -> docker_29 or docker: 28 -> 29 or similar to change the default version
  A second PR to drop docker_28 (drops are normally not backported into stable releases)

@fabianhjr I think `docker: 28 -> 29` should also be in the second PR, not the first, right? (We wouldn't backport the major version bump.)

 
> Also, is it required to rename/squash the commits to match the commit naming you mention or will this whole PR be squashed?

@HarryPeach We don't squash PRs, so amending/interactive rebasing would be needed.

(I'm not ignoring the rest of your question, just want to make sure Fabián and I agree so we don't send you in circles :) )
