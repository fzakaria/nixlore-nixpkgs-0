From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: require GitHub handle (enforce via CI)
Date: Wed, 27 Aug 2025 10:46:14 +0000
Message-ID: <437085.c3227687098@nixpkgs.nixlore.dev>
In-Reply-To: <437085@nixpkgs.nixlore.dev>
References: <437085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437085#issuecomment-3227687098
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to separate the decision about whether we are going to do this from enforcing this via CI. This PR enforces it via CI. We essentially have already agreed on the fact that we want to do this, by big majority, taking the previous discussions and this PR together. Thus, I opened #437469 to put this decision down into our guidelines and documentation.

As mentioned over there, to not split discussion among different places, please keep any discussion about "do we want to do this at all" in **here**. Before posting any new arguments, please make sure to go through the arguments already presented here and in #273220, especially the nice summary in https://github.com/NixOS/nixpkgs/pull/273220#issuecomment-1862955679. It only makes sense to continue this discussion with **new** input, not bringing up everything that has been discussed already.
