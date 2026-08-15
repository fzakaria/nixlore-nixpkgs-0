From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nezha: 2.3.2 -> 2.3.7; nezha-theme-admin: 2.2.5 -> 2.3.4
Date: Sat, 15 Aug 2026 14:14:53 +0000
Message-ID: <552977.c5302619336@nixpkgs.nixlore.dev>
In-Reply-To: <552977@nixpkgs.nixlore.dev>
References: <552977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552977#issuecomment-5302619336
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### `x86_64-linux`
> ❌ 1 package still failing to build (also failed on master):
> 
>     * nixosTests.nezha

I tested on my machine and it passed. 🤔


EDIT: `  error: feature 'uid-range' requires the setting 'auto-allocate-uids' to be enabled`, gha lacks this feature
