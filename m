From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name/README: explicitly suggest version specific override interfaces
Date: Sat, 20 Sep 2025 16:53:08 +0000
Message-ID: <444420.r3249132874@nixpkgs.nixlore.dev>
In-Reply-To: <444420@nixpkgs.nixlore.dev>
References: <444420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444420#pullrequestreview-3249132874
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I am okay with `withJdk` or similar as a colour for that particular bikeshed. (It’s a bit ambiguous since you’d usually expect that to be a boolean meaning “use a JDK at all?”, but one can always disambiguate with `withJdkPackage` or such.)

I think it’s orthogonal to the specific thing being discussed in this part of the README – I don’t think we want every single version pin to be like this for precisely the reason given here, and many package maintainers prefer to expose fewer intended‐as‐stable‐API flags rather than more, given the support burden of the combinatorial explosion in integration and limits of automated validation – and not in contradiction to it, but we could add a note to the place feature flags are documented to say that they can also be of package type? TBH, we don’t have coherent guidelines on flags anyway, given the wide variation in naming they have. Standardizing that stuff seems like a separate task.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
