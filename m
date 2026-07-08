From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildFHSEnv, appimageTools: support finalAttrs
Date: Wed, 08 Jul 2026 16:30:48 +0000
Message-ID: <498806.c4916986323@nixpkgs.nixlore.dev>
In-Reply-To: <498806@nixpkgs.nixlore.dev>
References: <498806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498806#issuecomment-4916986323
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it'd be better to target staging in case this breaks anything

I'm not sure, rebuild count is "only" 238 and it should be fine? This change only really affects leaf packages, and aside from build failures I don't really see how going to staging would help testing them better... Regardless, I'll try to run a nixpkgs-review on this PR.
