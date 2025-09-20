From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karabiner: add old versions to support old darwin systems
Date: Sat, 20 Sep 2025 04:52:18 +0000
Message-ID: <444519.r3248386742@nixpkgs.nixlore.dev>
In-Reply-To: <444519@nixpkgs.nixlore.dev>
References: <444519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444519#pullrequestreview-3248386742
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Nixpkgs 25.11 will only support macOS 14 and later, as announced in the 25.05 release notes. It seems like Karabiner Elements 15 supports macOS 13 and later, so I don’t think this makes sense to do, as all of the previous versions will be for macOS versions we don’t intend to support in the upcoming release. We already dropped support for versions below macOS 11 in 25.05, so packaging Karabiner Elements 13 for Catalina especially doesn’t make sense. Let me know if I’ve misinterpreted the data here.
