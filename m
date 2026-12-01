From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pob-redux: init at 0.8.5
Date: Tue, 01 Dec 2026 18:52:38 +0000
Message-ID: <595048.r6137861804@nixpkgs.nixlore.dev>
In-Reply-To: <595048@nixpkgs.nixlore.dev>
References: <595048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595048#pullrequestreview-6137861804
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'll probably want a `passthru.updateScript`. I'm not sure `nix-update-script` will work out of the box with the way this expression is set up.
