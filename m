From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jotty: init at 2.5.0
Date: Fri, 13 Nov 2026 02:38:59 +0000
Message-ID: <585998.c6842170940@nixpkgs.nixlore.dev>
In-Reply-To: <585998@nixpkgs.nixlore.dev>
References: <585998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585998#issuecomment-6842170940
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @magicquark Thanks for the review and for testing it!

You are welcome.

I do, however, have a more general concern with regard to the maturity of this software and the likelihood that it will be used by a reasonable number of people. Some reasons:

- Version 0.1.0, the first public version, was only released three weeks ago indicating that this is a quite new package.
- The package has no issues, pull requests or stars at its [upstream repository](https://github.com/justanoobcoder/jotty/).
- According to [Repology](https://repology.org/project/jotty/versions), it is only packaged in the AUR, and was released there just this week. It has a popularity of zero with no votes.

As per our contributing guidance, we should consider the following questions when considering a new addition to Nixpkgs. I am not sure that the threshold is met for the following two points:
> Is the package ready for general use?
> How realistic is it that it will be used by other people? 

https://github.com/NixOS/nixpkgs/blob/55c29aec785a9b8f2d90519c70b4db30a52d0d92/pkgs/README.md?plain=1#L32-L48

I believe that it may be prudent to wait and see:
- if this PR gets more interest from others
- how this package performs in the AUR

Note that we also have [NUR](https://github.com/nix-community/NUR), which may be more appropriate at this stage.
