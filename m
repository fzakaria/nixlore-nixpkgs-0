From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rosec: init at 0.0.28
Date: Fri, 10 Jul 2026 16:11:48 +0000
Message-ID: <519494.c4937256877@nixpkgs.nixlore.dev>
In-Reply-To: <519494@nixpkgs.nixlore.dev>
References: <519494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519494#issuecomment-4937256877
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@EpicEric Out of pure interest and because I'd like to learn: What good would this do in this case? A revert of this entire commit wouldn't affect backwards compatibility in any way, so I wonder what I am not seeing here. Is it easier to review that way?

The reason I grouped these things together is that the integration test only make sense with all changes together. I suppose it would make sense to add the packages separately.
