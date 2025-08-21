From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chickenPackages.chickenEggs: Adapt update script to infrastructure changes
Date: Thu, 21 Aug 2025 07:14:01 +0000
Message-ID: <433457.c3209306957@nixpkgs.nixlore.dev>
In-Reply-To: <433457@nixpkgs.nixlore.dev>
References: <433457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433457#issuecomment-3209306957
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nagy Very good, let's switch over to your suggested approach then! @mario-goulart Thanks for making the repos also available via HTTPS - the fact that they were only accessible via the plain `git` protocol made me shy away from using it. The only drawback compared to using the index is that it doesn't allow us to (conveniently) access old egg versions but that shouldn't be an issue. I'll close this PR here to preserve it for future reference and make a new one!
