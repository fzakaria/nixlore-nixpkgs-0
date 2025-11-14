From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: set default to 1.7, mark 1.6 unsupported, warn on pending alias removal
Date: Fri, 14 Nov 2025 23:17:47 +0000
Message-ID: <439327.c3535017775@nixpkgs.nixlore.dev>
In-Reply-To: <439327@nixpkgs.nixlore.dev>
References: <439327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439327#issuecomment-3535017775
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sure this has been discussed before but I just can't find where: What's the reason we provide an attribute for every version but no default that we bump with every new release?
I get that some people want more stability but that could also be achieved by not having a default for `services.kanidm.package `.

EDIT: I found https://github.com/NixOS/nixpkgs/issues/439180#issuecomment-3242917421, sorry.
