From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-berry: 4.13.0 -> 4.14.1
Date: Sat, 25 Apr 2026 12:32:59 +0000
Message-ID: <512685.c4319619796@nixpkgs.nixlore.dev>
In-Reply-To: <512685@nixpkgs.nixlore.dev>
References: <512685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512685#issuecomment-4319619796
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure this breaks _literally every package that uses fetchYarnDeps_. Reverting.
