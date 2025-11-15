From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apache-orc: 2.1.2 -> 2.2.1, arrow-cpp: 20.0.0 -> 22.0.0
Date: Sat, 15 Nov 2025 16:20:30 +0000
Message-ID: <461569.c3536641635@nixpkgs.nixlore.dev>
In-Reply-To: <461569@nixpkgs.nixlore.dev>
References: <461569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461569#issuecomment-3536641635
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I started an attempt [here](https://github.com/GaetanLepage/nixpkgs/commit/20b730a0979081588ebc81a34f74491552a96652), but did not manage to have it built...

Last time I tried building pyarrow with the changes from https://github.com/NixOS/nixpkgs/pull/426611 it worked, but that was rebased on master because I didn't want to build the entire closure.

Edit: I'll give it another try on staging-next.
