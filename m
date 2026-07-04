From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.{rocshmem,hipsparselt}: init at 7.2.3
Date: Sat, 04 Jul 2026 20:23:35 +0000
Message-ID: <538426.c4883702045@nixpkgs.nixlore.dev>
In-Reply-To: <538426@nixpkgs.nixlore.dev>
References: <538426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538426#issuecomment-4883702045
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice!

nitpick, can we use (lib.cmakeFeature/Bool..) for all the cmake flags for consistency?
