From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: process for dropping package that is a frequently-used dependency
Date: Tue, 04 Aug 2026 18:32:44 +0000
Message-ID: <548704.c5183090156@nixpkgs.nixlore.dev>
In-Reply-To: <548704@nixpkgs.nixlore.dev>
References: <548704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548704#issuecomment-5183090156
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Again, I'd like to quickly reiterate that my point isn't that anyone did anything against policy, my point is that the policy itself here is non-ideal. Just as the people cleaning up nixpkgs are volunteers, so are the package maintainers themselves. _In this specific case_, I believe that it's likely that the additional time package maintainers had to spend un-dropping their package and patching gtk-engine-murrine out of it ended up being more costly to the project as a whole than requiring that the gtk-engine-murrine removal have a tracking issue with a longer timeline would have been. This is obviously my subjective opinion and others should feel free to disagree, but nonetheless everyone here has to draw the line _somewhere_ (for example, if someone opened a PR dropping GTK 2 and all its dependents 2 years ago, I don't think anyone would consider it reasonable to merge it with only one week's notice), and I'd love to know where you think it should be.

Also, without a clear policy of when you _need_ to make a tracking issue and wait longer, you'll continue to get people that believe that a tracking issue should have been made or more time should have been given to respond as mass drops happen and are merged.
