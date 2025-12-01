From: "kahlstrm" <kahlstrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intune-portal: 1.2508.17-noble -> 1.2511.7-noble
Date: Mon, 01 Dec 2025 23:04:35 +0000
Message-ID: <465456.c3599341085@nixpkgs.nixlore.dev>
In-Reply-To: <465456@nixpkgs.nixlore.dev>
References: <465456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465456#issuecomment-3599341085
X-GitHub-Login: kahlstrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `1.2511.17-noble` works for me, but I did unenroll prior to it (and then re-enroll with it) while trying to fix stuff. 2508 did not work and I was getting a HTTP 400 in the logs from the enrollment endpoint.
> 
> Otherwise LGTM.

Hmm, which version of `microsoft-identity-broker` are you using with `1.2511.17-noble`? I was running into some odd errors when I tried to upgrade both this and `microsoft-identity-broker` (to match the .deb requirements)
