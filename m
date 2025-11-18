From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/labels: close empty PRs
Date: Tue, 18 Nov 2025 14:19:11 +0000
Message-ID: <453060.c3547838990@nixpkgs.nixlore.dev>
In-Reply-To: <453060@nixpkgs.nixlore.dev>
References: <453060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453060#issuecomment-3547838990
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was reverted in #462820:

> GitHub' API repeatedly returns wrong data which causes closed PRs when the changes had not been merged, yet.
>
> We have closed a bit more than 100 PRs overall, most of them initially - the feature is not really that important overall.
