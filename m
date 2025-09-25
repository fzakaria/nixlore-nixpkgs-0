From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: discourage style reviews not based on written rules
Date: Thu, 25 Sep 2025 10:27:57 +0000
Message-ID: <445898.c3333309040@nixpkgs.nixlore.dev>
In-Reply-To: <445898@nixpkgs.nixlore.dev>
References: <445898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445898#issuecomment-3333309040
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do these undocumented rules include `finalAttrs` vs `rec` choice?

No, that's not style, that's a functional difference.

(that does **not** mean "migrate to finalAttrs" is in general accepted to be strictly better - so any "please migrate to finalAttrs" without a compelling reason is useless churn as well - and should be avoided in reviews)
