From: "colepearson27" <colepearson27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderhub: init at 0.19.1
Date: Fri, 23 Oct 2026 15:30:36 +0000
Message-ID: <577895.c6368497916@nixpkgs.nixlore.dev>
In-Reply-To: <577895@nixpkgs.nixlore.dev>
References: <577895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577895#issuecomment-6368497916
X-GitHub-Login: colepearson27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, Please change the line

changelog = "https://github.com/apotdevin/thunderhub/releases/tag/v${finalAttrs.version}";

to

changelog = "https://github.com/apotdevin/thunderhub/releases/tag/${finalAttrs.src.tag}";

because

This is a minor change which will help maintainability of this package. If the tag used to build the software ever changes it will be reflected in the new changelog link without halving to make additional adjustments to the package.
