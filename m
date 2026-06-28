From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildFHSEnv, appimageTools: support finalAttrs
Date: Sun, 28 Jun 2026 08:53:35 +0000
Message-ID: <498806.r4587271108@nixpkgs.nixlore.dev>
In-Reply-To: <498806@nixpkgs.nixlore.dev>
References: <498806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498806#pullrequestreview-4587271108
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this solved a big problem for me so i'm really happy to see this!

i think if we can mirror the original mk drv no cc and excludes all the previous args (or there's a reason to not do that), we should get 0 rebuilds
