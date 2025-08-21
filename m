From: "blemouzy" <blemouzy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcompare: 4.4.7.28397 -> 5.2.0.31950
Date: Thu, 21 Aug 2025 08:35:39 +0000
Message-ID: <435513.c3209558147@nixpkgs.nixlore.dev>
In-Reply-To: <435513@nixpkgs.nixlore.dev>
References: <435513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435513#issuecomment-3209558147
X-GitHub-Login: blemouzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used `ldd` to find all dependencies of:
- lib/beyondcompare
  - BCompare
  - lib7z.so
  - libcloudstorage.so.22.0
  - libQt5Pas.so.1
  - libunrar.so
  - ext/*amd64.so

 I hope that's the right way to do it (it results in a long list of dependencies).
