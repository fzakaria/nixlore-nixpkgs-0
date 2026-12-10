From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zzt-rust: init at 1.0.1
Date: Thu, 10 Dec 2026 03:40:15 +0000
Message-ID: <600096.c7574166527@nixpkgs.nixlore.dev>
In-Reply-To: <600096@nixpkgs.nixlore.dev>
References: <600096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600096#issuecomment-7574166527
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210034015.R7aYd5FjI4vlCbHtN25sUWYtjWBbwfR9gW3G2Yh8G3A@z>

I see it's behind upstream. Please update that. Also squash your commits so it's only the maintainer add and init commits.

Overall it looks good to me. Playing fine for me. My only concerns are you need to use the desktop entry or launch argument, otherwise it loads a blank board, and the fact it is a fresh project.

If someone can verify Darwin works, that'd be good.
