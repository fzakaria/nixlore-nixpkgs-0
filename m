From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cef-binary: patch ANGLE libraries only before CEF 152
Date: Thu, 22 Oct 2026 06:51:46 +0000
Message-ID: <571896.c6334671837@nixpkgs.nixlore.dev>
In-Reply-To: <571896@nixpkgs.nixlore.dev>
References: <571896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571896#issuecomment-6334671837
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks, happy to include it. One question on the version before I do.
> 
> `update.sh` takes the first stable entry in CEF's `index.json` listing builds by date across every branch CEF still maintains (144, 150, 152 and 154 all had stable builds this month). Its last three runs picked 154.0.28 then 150.0.22 (older than the current 151.3.16) and then 152.0.14. nixpkgs-update skips its newer-version check for packages with an update script so only the open #554319 branch stopped the 150.0.22 run.
> 
> I'd bump to 154.0.34 and change `update.sh` to pick the highest stable version instead of the newest build. Does that work for you @nyabinary or would you prefer the script change in its own PR?

Yeah that would work (putting the update script change in this PR) seems like it was an oversight with the original update script PR.
