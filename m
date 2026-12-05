From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg25: init at 2.5.24
Date: Sat, 05 Dec 2026 09:08:46 +0000
Message-ID: <597475.c7435427703@nixpkgs.nixlore.dev>
In-Reply-To: <597475@nixpkgs.nixlore.dev>
References: <597475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597475#issuecomment-7435427703
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are in complete agreement that OpenPGP support is vitally important for GnuPG to have, which is why I made sure the package has the complete FreePG patch set applied. I think this means the PR is ready to merge?

I also agree with the notion that we as maintainers have a responsibility for the user experience. In case of GnuPG, users have explicitly requested a package of the 2.5.x version for well over a year now. As a long-term Nix contributor with 17000+ commits in over 16 years I feel an obligation to share the working package I have with a general user-base who may not have the ability to package this important tool themselves and therefore depend on us to make a working solution available to them.

I am aware of the political controversy around the 2.5.x implementation. However, we just don't need to take a stance in that discussion because our great distribution allows us to add GnuPG 2.5.x easily as an *option*. There is no need to switch our default package to 2.5.x yet. We can offer the 2.5.x version to users who want it while staying agnostic to whether to endorse it or not. We can leave the choice to our users. Therefore, I see no reason to delay this PR any further.
