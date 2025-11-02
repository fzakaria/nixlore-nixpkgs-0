From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openobserve: 0.14.7 -> 0.15.3
Date: Sun, 02 Nov 2025 21:14:54 +0000
Message-ID: <457421.c3478359242@nixpkgs.nixlore.dev>
In-Reply-To: <457421@nixpkgs.nixlore.dev>
References: <457421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457421#issuecomment-3478359242
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today nixpkgs-review work perfectly...

I have a growing suspicion tests are not thread safe. i.e. we can only run one test at a time. The fact it looks like database tests to shared database is kind of a red flag actually.

Will try '--test-threads=1'.
