From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamcontroller: Add updateScript
Date: Wed, 04 Nov 2026 16:08:05 +0000
Message-ID: <479718.r5771566794@nixpkgs.nixlore.dev>
In-Reply-To: <479718@nixpkgs.nixlore.dev>
References: <479718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479718#pullrequestreview-5771566794
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please rebase your branch. [The bot has not ran an attempt](https://nixkeeper.com/?pkg=streamcontroller), so we'll need the update script. 

We may need to use this instead:

``` nix
passthru.updateScript = nix-update-script {
  extraArgs = [ "--version=unstable" ];
};
```
