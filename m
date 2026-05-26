From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven_4: init at 4.0.0-rc5
Date: Tue, 26 May 2026 14:31:44 +0000
Message-ID: <516100.c4545078611@nixpkgs.nixlore.dev>
In-Reply-To: <516100@nixpkgs.nixlore.dev>
References: <516100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516100#issuecomment-4545078611
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@msgilligan you're raising a good point about the home-manager use-case. I think it's not home-manager specific though. You'd also want to be able to customize that when putting `maven_4` into `environment.systemPackages`. This raises the question whether the strategy of using `maven.overrideAttrs` is really the right approach here, or if we should just create `maven_4` from scratch, accepting some duplication between `maven_4` and `maven`.
