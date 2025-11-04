From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Unifying feature flag conventions in nixpkgs (enableXXX vs withXXX vs XXXSupport)
Date: Tue, 04 Nov 2025 11:02:37 +0000
Message-ID: <452987.c3485347742@nixpkgs.nixlore.dev>
In-Reply-To: <452987@nixpkgs.nixlore.dev>
References: <452987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452987#issuecomment-3485347742
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find more problematic the fact that inputs library functions, packages and build options are mixed together as function arguments.

If the build options are not structured or inspectable, a clean name convention doesn't help much: I still manually look at the source and see what the options are.
