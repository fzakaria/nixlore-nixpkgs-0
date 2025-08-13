From: "Petingoso" <Petingoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lanraragi: 0.9.21 -> 0.9.41
Date: Wed, 13 Aug 2025 21:29:11 +0000
Message-ID: <433491.c3185891552@nixpkgs.nixlore.dev>
In-Reply-To: <433491@nixpkgs.nixlore.dev>
References: <433491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433491#issuecomment-3185891552
X-GitHub-Login: Petingoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for this, I'll test it out soon
> 
> I'll check if #337669 is still an issue, but I'm assuming it still is.

Just want to present my trial and error for reference.

I had that issue when manually changing the content folder from the default to elsewhere.
Doing a symlink to desired location also had the same issue.

A bindmount of the default to the desired location did work.
