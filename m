From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-ci-local: install shell completions
Date: Sat, 15 Nov 2025 01:57:36 +0000
Message-ID: <461653.c3535381233@nixpkgs.nixlore.dev>
In-Reply-To: <461653@nixpkgs.nixlore.dev>
References: <461653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461653#issuecomment-3535381233
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The generated completion appears to be for `.../index.js`, not for `gitlab-ci-local`.
I think it is because yargs uses the argv0 value to determine the name of the command to complete, and nix uses wrapper scripts that change the name of argv0.

I found a related issue about this: https://github.com/firecow/gitlab-ci-local/issues/1672
