From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pob-redux: init at 0.8.5
Date: Wed, 02 Dec 2026 10:38:08 +0000
Message-ID: <595048.c7342758681@nixpkgs.nixlore.dev>
In-Reply-To: <595048@nixpkgs.nixlore.dev>
References: <595048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595048#issuecomment-7342758681
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you add `++ lib.platforms.darwin` to the platforms section you can see what nixpkgs-review-gha says about building it. usually might need one or two extra libraries but most of the time thats unneeded in my experience.
