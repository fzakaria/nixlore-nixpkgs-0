From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multiple-outputs.sh: Fix propagatedBuildOutputs and structuredAttrs
Date: Fri, 04 Sep 2026 15:50:40 +0000
Message-ID: <553979.c5543021038@nixpkgs.nixlore.dev>
In-Reply-To: <553979@nixpkgs.nixlore.dev>
References: <553979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553979#issuecomment-5543021038
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would the regression test demonstrate this is correct without waiting for either of those packages to build? Seems to me like we should add the test and just merge it, and let those dependencies be fixed later.
