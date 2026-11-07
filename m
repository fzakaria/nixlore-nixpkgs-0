From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] hdf5_2: make default version
Date: Sat, 07 Nov 2026 19:30:23 +0000
Message-ID: <584219.c6712004267@nixpkgs.nixlore.dev>
In-Reply-To: <584219@nixpkgs.nixlore.dev>
References: <584219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584219#issuecomment-6712004267
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @markuskowa do you think the Szip related changes could be made in a separate non-draft PR? 

Yes, it touches a lot of packages here. I ended up with all these changes because they are quite intertwined. A lot of packages were looking for `szipSupport` to determine if szip should be used or not. Splitting this into a separate PR would have to introduce some intermediate step, such as adding the `szipSupport`  flag to hdf5.

> Also the strictDeps & structeredAttrs could be separated too IMO.

Sure, but that is a rather minor change (you mean a separate commit here?).
