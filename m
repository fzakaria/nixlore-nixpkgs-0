From: "Jacka10086" <Jacka10086@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mac80211-hwsim-mgmt: init at unstable-2020-03-11
Date: Sun, 06 Sep 2026 03:41:50 +0000
Message-ID: <560109.c5556687432@nixpkgs.nixlore.dev>
In-Reply-To: <560109@nixpkgs.nixlore.dev>
References: <560109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560109#issuecomment-5556687432
X-GitHub-Login: Jacka10086
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @RossSmyth — reopened as #560109 with the unmodified official template (as requested on #560091). I've also switched the source to the [ramonfontes fork](https://github.com/ramonfontes/mac80211_hwsim_mgmt) that Mininet-WiFi actually vendors, pinned at `9d2cb21` (2020-03-11), since the original upstream repo has been unmaintained since 2017. Both PRs are now fully green and the packages build locally.

cc @teto — you maintain [mininet](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/mi/mininet/package.nix). These two tools (`hwsim_mgmt` here and the related `wmediumd` init in #560400) are dependencies of Mininet-WiFi wireless SDN setups, which is my use case. Happy to make any changes. Thanks for taking a look when you have a moment!
