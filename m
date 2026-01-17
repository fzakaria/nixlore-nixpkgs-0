From: "Ind-E" <Ind-E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pandoralauncher: init at 2.7.3
Date: Sat, 17 Jan 2026 00:50:49 +0000
Message-ID: <479811.c3762405992@nixpkgs.nixlore.dev>
In-Reply-To: <479811@nixpkgs.nixlore.dev>
References: <479811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479811#issuecomment-3762405992
X-GitHub-Login: Ind-E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, I resolved the problems with graphics dependencies, and I'm able to launch minecraft successfully by overriding the path to the java binary using the in-app settings. 

The way I see it, we are now waiting on https://github.com/Moulberry/PandoraLauncher/issues/42, and then we can expose jdk paths by using the environment variable.

I'm not sure if it makes sense to try and get this version merged, because it is technically usable by overriding the path to java.
