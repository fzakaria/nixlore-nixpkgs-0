From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: split desktop app into t3code-desktop and t3code-cli
Date: Wed, 26 Aug 2026 16:05:35 +0000
Message-ID: <555814.c5427805187@nixpkgs.nixlore.dev>
In-Reply-To: <555814@nixpkgs.nixlore.dev>
References: <555814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555814#issuecomment-5427805187
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks good to me. I think it is a good move, but I'm not sure I would like to break people configs by moving the package around `t3code `-> `t3code-desktop` unexpectedly, just like that

I think policy is adding aliases only if it landed in stable already. ~think it wasn't? might want to double check~

it's on 26.05, how do we want to proceed? it wouldn't fail outright but it would point to the cli/server now
do we add an alias for t3code to desktop? a warning to choose between the new options? or do we keep t3code for the whole one and name the other -cli?
