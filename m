From: "viluon" <viluon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fix structuredExtraConfig
Date: Tue, 19 Aug 2025 14:09:23 +0000
Message-ID: <431115.c3200929093@nixpkgs.nixlore.dev>
In-Reply-To: <431115@nixpkgs.nixlore.dev>
References: <431115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431115#issuecomment-3200929093
X-GitHub-Login: viluon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Damn, this broke my config here: https://github.com/viluon/nixos/pull/116

Thank you for the fix. However, I fully agree with @dnr: this is a serious breaking change that shouldn't have made it into 25.05 this easily or at all.

I think that this needs a backwards-compatible fix ASAP to resolve the breaking change, perhaps with a deprecation warning on the old name.

**EDIT**: hold on, was this a fix at all? As @dnr pointed out, `extraStructuredConfig` _is_ the documented name. A fix should align the implementation with its specification, but this PR did the opposite. Are there other sources that say `structuredExtraConfig` should be the attribute name?
