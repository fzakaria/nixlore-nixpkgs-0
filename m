From: "bb4242" <bb4242@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog-7.0: init at 7.0.6, opensearch-2: reinit at 2.19.5
Date: Tue, 01 Dec 2026 01:42:32 +0000
Message-ID: <508573.rc4748067156@nixpkgs.nixlore.dev>
In-Reply-To: <508573.patch.4432ff3c2ff5@nixpkgs.nixlore.dev>
References: <508573@nixpkgs.nixlore.dev> <508573.patch.4432ff3c2ff5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508573#discussion_r4748067156
X-GitHub-Login: bb4242
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensearch-2/package.nix b/pkgs/by-name/op/opensearch-2/package.nix

I'd love for this PR to be merged, since right now, the versions of graylog (6.1) and opensearch (3.5) in nixpkgs are not mutually compatible. However, if we update this PR to graylog 7.2, then that should be compatible with the opensearch version that already exists in nixpkgs, and we wouldn't need to bring back opensearch 2 here. See [here](https://go2docs.graylog.org/current/downloading_and_installing_graylog/compatibility_matrix.htm#CompatibilityforGraylogOpenandEnterprisewithOpenSearch) for a version compatibility chart.
