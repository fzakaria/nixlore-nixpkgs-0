From: "fredclausen" <fredclausen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos-needsreboot: init at 0.2.2
Date: Tue, 02 Dec 2025 17:30:28 +0000
Message-ID: <466639.c3603198536@nixpkgs.nixlore.dev>
In-Reply-To: <466639@nixpkgs.nixlore.dev>
References: <466639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466639#issuecomment-3603198536
X-GitHub-Login: fredclausen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [#303764 (review)](https://github.com/NixOS/nixpkgs/pull/303764#pullrequestreview-1999225162)
> 
> > Using rust for such a simple comparison is overkill. We can easily check this in 5 lines of bash if the kernel booted is different from the latest generation. Also systemd could also be re-execed.
> 
> If you write the changed store path to the activation script and compare it with the before change, you can get a built-in notice, so the package makes little sense.

That's fair. I updated the original program you mentioned in the previous PR because I liked this approach for myself, and the version from the original author was broken. If this package isn't considered usable, I understand. Whatever your decision, I appreciate everyone's time in reviewing this and helping me understand this process better.
