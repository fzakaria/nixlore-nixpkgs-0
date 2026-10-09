From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {maintainers,lib}/upgradeGroups: init
Date: Fri, 09 Oct 2026 19:35:25 +0000
Message-ID: <572185.c6087911689@nixpkgs.nixlore.dev>
In-Reply-To: <572185@nixpkgs.nixlore.dev>
References: <572185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572185#issuecomment-6087911689
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for pushing this forward!

One advantage of the string-based approach which this approach loses is that you could compare two packages to see if they belong to the same group. I think I would want to do something like that in the update script fetcher, in order to only generate one task per update group. Why did you choose this approach instead?

**Edit:** Oops, I just saw that sneaky `inherit name;`! Never mind.
