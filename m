From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMavenPackage: remove cache directory from dependencies
Date: Fri, 08 May 2026 07:32:15 +0000
Message-ID: <476018.c4404566317@nixpkgs.nixlore.dev>
In-Reply-To: <476018@nixpkgs.nixlore.dev>
References: <476018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476018#issuecomment-4404566317
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there are no rebuilds because there are no packages that use `buildOffline = false`. I probably put the fix in the wrong place. Anyway, I don't have much interest in this PR now
