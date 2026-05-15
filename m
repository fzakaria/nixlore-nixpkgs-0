From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: fix build on Darwin
Date: Fri, 15 May 2026 16:10:49 +0000
Message-ID: <515997.c4461381782@nixpkgs.nixlore.dev>
In-Reply-To: <515997@nixpkgs.nixlore.dev>
References: <515997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515997#issuecomment-4461381782
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@karlbeecken I get the same failure in my other approach, even though the sysroot specified (`-isysroot /nix/store/s2153qblp6ip6z8h41d8hf1i4nr2cfn1-apple-sdk-15.5/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk`) and the `CoreFoundation.framework/CoreFoundation.tbd` actually exists. I think it may be a separate issue... which is going to be much more annoying to debug since it's a few hours into the build.
