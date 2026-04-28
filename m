From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] various: migrate packages to by-name
Date: Tue, 28 Apr 2026 19:35:38 +0000
Message-ID: <514031.c4338473169@nixpkgs.nixlore.dev>
In-Reply-To: <514031@nixpkgs.nixlore.dev>
References: <514031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514031#issuecomment-4338473169
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just checked upstream <https://github.com/netdata/netdata/blob/90f88d722bcf84c153a6a64873070cf559b4a8bc/packaging/installer/methods/source.md?plain=1#L36-L37> I think `netdata` does not need the `protobuf` override anymore. I also found a commit to fix version 30 <https://github.com/netdata/netdata/commit/a6cc2215f49be2f862cbd8747555b561dc0d6eef>. I managed to build both versions with the latest `protobuf` version.
