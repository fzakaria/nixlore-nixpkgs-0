From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stirling-pdf: Proprietary features and login seem to be enabled
Date: Fri, 29 May 2026 21:15:49 +0000
Message-ID: <515792.c4579947185@nixpkgs.nixlore.dev>
In-Reply-To: <515792@nixpkgs.nixlore.dev>
References: <515792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515792#issuecomment-4579947185
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/524498 I seem to have been able to use DISABLE_ADDITIONAL_FEATURES, but I set it as an environment variable.
So now no login is needed.

I don't know if people actually depend on the proprietary security parts, so I don't know how much of an effect this will have on people's deployments.

Should I re-enable it and figure out the details later? I mean, not having the login thingy is a breaking change.
