From: "lunaticabs" <lunaticabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mat4py: init at 0.6.0
Date: Fri, 24 Oct 2025 11:02:52 +0000
Message-ID: <454464.c3442531928@nixpkgs.nixlore.dev>
In-Reply-To: <454464@nixpkgs.nixlore.dev>
References: <454464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454464#issuecomment-3442531928
X-GitHub-Login: lunaticabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's true. How could this wrong hash works with the right rev? Won't nix notice there is a hash conflict? 😂

I've figured out this issue, it's because I didn't enable sandbox. Really a lesson.
