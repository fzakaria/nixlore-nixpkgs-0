From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] js8call: replace with js8call-improved
Date: Wed, 11 Feb 2026 00:07:55 +0000
Message-ID: <486609.c3881381870@nixpkgs.nixlore.dev>
In-Reply-To: <486609@nixpkgs.nixlore.dev>
References: <486609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486609#issuecomment-3881381870
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for taking a look! Replacing the package sounds great to me, so we won't be confusing people with broken software.
> 
> And in that case should I still keep the new js8call in the `by-name` folder, renaming it to `js8call`, and remove the old one from `applications/radio`? The linter made it seem like we are supposed to go in that direction but I don't really know what's appropriate.

I would move `js8call` to `by-name` without any modifications in 1 commit. Then in a separate commit update it with the changes for 2.5.2
