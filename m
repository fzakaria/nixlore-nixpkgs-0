From: "KevinGimbel" <KevinGimbel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] mktoc: init at 4.0.0
Date: Fri, 12 Dec 2025 08:53:55 +0000
Message-ID: <468142.c3645542215@nixpkgs.nixlore.dev>
In-Reply-To: <468142@nixpkgs.nixlore.dev>
References: <468142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468142#issuecomment-3645542215
X-GitHub-Login: KevinGimbel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NetaliDev hey there, sorry for cold-mentioning you here but since you approved the original PR I thought you may be able to help me with the issues here? 

The ofBorg builds fail with
```
Cannot nix-instantiate `maintainers` because:
error: attribute 'maintainers' in selection path 'maintainers' not found
Cannot nix-instantiate `maintainers.passthru.tests` because:
error: attribute 'maintainers' in selection path 'maintainers.passthru.tests' not found
Cannot nix-instantiate `mktoc.passthru.tests` because:
error: attribute 'tests' in selection path 'mktoc.passthru.tests' not found
```

I do not understand why and what I should do to make them pass and/or skip. I'm very happy for any pointers in the right direction! Thanks in advance. :)
