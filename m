From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `android-studio`: doesn't work with `jetbrains.plugins.addPlugins`
Date: Tue, 13 Jan 2026 11:46:40 +0000
Message-ID: <479647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479647
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to get Android Studio with the IdeaVIM plugin. I used [nix-community/nix-jetbrains-plugins](https://github.com/nix-community/nix-jetbrains-plugins) to get the plugin derivations (since `jetbrains.plugins.addPlugins` no longer supports passing plugin names). However, I couldn't get it to work.

I created the issue https://github.com/nix-community/nix-jetbrains-plugins/issues/177. There we concluded that `android-studio` and `jetbrains.plugins.addPlugins` don't work together in the first place.

Can we do something about this?

It feels wrong to mention all the Android Studio maintainers for this so I will pick one at random.
@RossComputerGuy

---
GitHub: https://github.com/NixOS/nixpkgs/issues/479647
