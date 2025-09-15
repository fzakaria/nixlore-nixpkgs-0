From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apparmor-parser: use full path for `aa-status`
Date: Mon, 15 Sep 2025 17:27:39 +0000
Message-ID: <443208.r3225627202@nixpkgs.nixlore.dev>
In-Reply-To: <443208@nixpkgs.nixlore.dev>
References: <443208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443208#pullrequestreview-3225627202
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not opposed to removing `which` here, but there may be better ways less prone to breakage. Your solution is the same as before, but it wasn't great to begin with...
