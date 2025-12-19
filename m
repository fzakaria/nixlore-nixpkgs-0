From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: remove python dependency
Date: Fri, 19 Dec 2025 10:32:17 +0000
Message-ID: <472079.c3674526297@nixpkgs.nixlore.dev>
In-Reply-To: <472079@nixpkgs.nixlore.dev>
References: <472079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472079#issuecomment-3674526297
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to trigger actions to fix those, I believe, otherwise `nixpkgs-review` doesn't work (waiting for eval results)
https://github.com/user-attachments/assets/ebb725cb-c3a0-4d75-bda3-8cd7fdf144f7
You could achieve it with
```sh
git commit --amend --no-edit
git push --force
```
this will change the commit hash and trigger actions.

Also the PR name should contain name of the package like this `gemini-cli: remove python dependency`
