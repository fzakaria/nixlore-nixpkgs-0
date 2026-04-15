From: "Myzel394" <Myzel394@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonar: init at 0.2.9
Date: Wed, 15 Apr 2026 13:42:35 +0000
Message-ID: <501774.c4252565932@nixpkgs.nixlore.dev>
In-Reply-To: <501774@nixpkgs.nixlore.dev>
References: <501774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501774#issuecomment-4252565932
X-GitHub-Login: Myzel394
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, it was about spending the time to update the package, which makes no sense unless it will get merged. Updates will be done by ryantm after the merge anyway. There are three more releases since my last change already, and there will be many more. So I thought have the commit bit and I should do it manually one more time.

I think that's up to you. I personally always keep the PRs up-to-date. I think for ryantm to work you need to provide a `passthru.updateScript = nix-update-script { };`
