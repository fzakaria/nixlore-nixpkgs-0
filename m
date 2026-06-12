From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] minimal-bootstrap: Hook up with stdenv
Date: Fri, 12 Jun 2026 15:42:48 +0000
Message-ID: <479322.c4692787619@nixpkgs.nixlore.dev>
In-Reply-To: <479322@nixpkgs.nixlore.dev>
References: <479322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479322#issuecomment-4692787619
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bisect claims that [5500570](https://github.com/NixOS/nixpkgs/commit/5500570e9fb65725c44c627049b0404df7027596) broke `gccgo`

Thanks for the heads-up and sorry, I'll see if I can debug this. I suppose I'll have to `nixpkgs-review` gccgo builds in the future.

EDIT: one of the notable differences between the logs across 5500570 is that egrep is missing. I'm going to test with egrep added in.
