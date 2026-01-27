From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] albert: 33.0.1 -> 34.0.5
Date: Tue, 27 Jan 2026 08:00:00 +0000
Message-ID: <481865.c3803676794@nixpkgs.nixlore.dev>
In-Reply-To: <481865@nixpkgs.nixlore.dev>
References: <481865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481865#issuecomment-3803676794
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are multiple ways to do this. The simplest in your case would be to `git reset HEAD~3` (removed the 3 commmits, should keep your changes staged) and then just to create one single commit, push it with `git push --force-with-lease`. A better way for multiple commits is to use `git rebase`.
