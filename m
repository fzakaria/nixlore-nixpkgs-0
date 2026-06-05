From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meta.generated: set for script-created package sets
Date: Fri, 05 Jun 2026 08:43:13 +0000
Message-ID: <528290.c4629709892@nixpkgs.nixlore.dev>
In-Reply-To: <528290@nixpkgs.nixlore.dev>
References: <528290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528290#issuecomment-4629709892
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I broadly agree with your comment.

That being said, some of these functions (for example for the `typst`) ecosystem explicitly state they are not meant for external consumption and don't even expose themselves. This is perfectly fine I think.

I agree that if the builder is exposed to downstream consumers it should be set in the update script. vimPlugins for example.
