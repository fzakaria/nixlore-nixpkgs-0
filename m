From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sdrangel: fix build
Date: Fri, 10 Oct 2025 08:45:06 +0000
Message-ID: <449871.c3388917734@nixpkgs.nixlore.dev>
In-Reply-To: <449871@nixpkgs.nixlore.dev>
References: <449871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449871#issuecomment-3388917734
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the CMake 4 tracking issue #445447, we should only set `-DCMAKE_POLICY_VERSION_MINIMUM=3.5` in some very special cases, and prefer patching the packages in question instead. I already went through a bunch of the deps in question and submitted upstream fixes/backported upstream commits that didn't make it into a release yet, and it should be doable to also do so for the rest of the deps here.
