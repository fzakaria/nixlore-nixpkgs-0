From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: 2025-07-23T15-54-02Z -> 2025-09-07T16-13-09Z
Date: Tue, 09 Sep 2025 19:23:29 +0000
Message-ID: <441336.c3271995961@nixpkgs.nixlore.dev>
In-Reply-To: <441336@nixpkgs.nixlore.dev>
References: <441336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441336#issuecomment-3271995961
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > since this triggers numerous rebuilds, consider rebasing on `staging` and switch the PR to it in Github WebUI as well
> 
> but the previous pull request goes to the master branch. #439429

This was my mistake. I think staging is the right place now that arrow-cpp depends on minio.
