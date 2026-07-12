From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins: 2.555.3 -> 2.568.1
Date: Sun, 12 Jul 2026 15:58:12 +0000
Message-ID: <540155.c4951822901@nixpkgs.nixlore.dev>
In-Reply-To: <540155@nixpkgs.nixlore.dev>
References: <540155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540155#issuecomment-4951822901
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems jenkins-job-builder does not support setuptools > 80. Should we drop it? https://opendev.org/jjb/jenkins-job-builder/src/branch/master/pyproject.toml

I use jenkins-job-builder for declarative job configuration in jenkins, so I would definitely not prefer to drop it. If you see in recent git history, there's many "[...]: use setuptools_80" commits now. I made https://github.com/NixOS/nixpkgs/pull/540677, but didn't realize the amount of rebuilds it causes. (It fixes jenkins-job-builder though, but I don't know what it breaks in the process...)
