From: "omarjatoi" <omarjatoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] google-cloud-sdk: compile pyc at build time
Date: Wed, 25 Mar 2026 14:10:32 +0000
Message-ID: <503108.c4126915749@nixpkgs.nixlore.dev>
In-Reply-To: <503108@nixpkgs.nixlore.dev>
References: <503108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503108#issuecomment-4126915749
X-GitHub-Login: omarjatoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to dismiss the github-actions bot review. I believe someone with committer rights will need to do that.
>If you need to merge this PR despite the warnings, please [dismiss](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/reviewing-changes-in-pull-requests/dismissing-a-pull-request-review) this review shortly before merging.

tl;dr for that diff is on `release-25.11` we had `PYTHONDONTWRITEBYTECODE = "1";` whereas on `master` it was `env.PYTHONDONTWRITEBYTECODE = "1";`.
