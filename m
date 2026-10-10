From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {maintainers,lib}/upgradeGroups: init
Date: Sat, 10 Oct 2026 19:15:45 +0000
Message-ID: <572185.c6101213872@nixpkgs.nixlore.dev>
In-Reply-To: <572185@nixpkgs.nixlore.dev>
References: <572185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572185#issuecomment-6101213872
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strategically, I want to move intelligence like this *out* of the update bot and into Nixpkgs, so maintainers have more direct control over it. That doesn't mean it has to go in `meta`; plenty of other designs would achieve this.
