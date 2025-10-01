From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arch-install-scripts: 29 -> 31
Date: Wed, 01 Oct 2025 15:13:04 +0000
Message-ID: <447746.c3356908761@nixpkgs.nixlore.dev>
In-Reply-To: <447746@nixpkgs.nixlore.dev>
References: <447746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447746#issuecomment-3356908761
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have time to directly poke at it right now and don't remember off the top of my head how I handled array syntax (I should add one to the test suite...), but resholve does generally normalize away the curly braces--have you tried just keeping `$sd_args`?
