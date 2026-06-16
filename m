From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "lib/systems: move kernel configuration out of the platform structure"
Date: Tue, 16 Jun 2026 05:16:50 +0000
Message-ID: <532148.c4715222022@nixpkgs.nixlore.dev>
In-Reply-To: <532148@nixpkgs.nixlore.dev>
References: <532148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532148#issuecomment-4715222022
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe just remove the assertion instead? 

I'm not familiar enough with the intention behind the assertion to know if that's safe. On first read of the diff, it looked like it was guarding some removed behaviour?
