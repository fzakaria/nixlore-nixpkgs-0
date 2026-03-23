From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Mon, 23 Mar 2026 14:03:32 +0000
Message-ID: <432957.r3991991726@nixpkgs.nixlore.dev>
In-Reply-To: <432957@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#pullrequestreview-3991991726
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was not feeling well these days, so I only went through the diff.

The evaluation tests and the build tests seem sound. As @philiptaron commits don't touch the actual build process, the building behavior should stay the same since I pushed my part of changes.

As long as the tests build, I approve @philiptaron's changes.
