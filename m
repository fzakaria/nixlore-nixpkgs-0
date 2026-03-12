From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Thu, 12 Mar 2026 18:11:20 +0000
Message-ID: <490985.c4048914565@nixpkgs.nixlore.dev>
In-Reply-To: <490985@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#issuecomment-4048914565
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey all, sorry for not being active recently. I've got some health issues going on IRL and haven't had much time for OSS recently. I want to get this merged, but I don't think I'll have time for at least a few weeks yet. 

Just an FYI so we don't do unnecessary work, there are some things I don't agree with in @sigmasquadrons approach - I'm happy to leave the plugin part up to you folks but I have some reservations about the static/dynamic configs and such. I don't want to try and micromanage everything and force my own vision on things, but I also don't want to end up with something that's better than the previous implementation in theory, but that becomes clunky to use or has caveats.
