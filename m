From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/bot: request reviewers
Date: Thu, 06 Nov 2025 08:55:28 +0000
Message-ID: <458604.c3495955995@nixpkgs.nixlore.dev>
In-Reply-To: <458604@nixpkgs.nixlore.dev>
References: <458604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458604#issuecomment-3495955995
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works when running in PRs, but fails on older artifacts in the scheduled run, because `owners.txt` is not available there, yet.

Fix in #459080
