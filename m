From: "yunusey" <yunusey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.8.0
Date: Wed, 10 Jun 2026 13:57:01 +0000
Message-ID: <530138.r4468508072@nixpkgs.nixlore.dev>
In-Reply-To: <530138@nixpkgs.nixlore.dev>
References: <530138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530138#pullrequestreview-4468508072
X-GitHub-Login: yunusey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Hi @CameronCandau,

The changes look great to me; thanks a lot! I verified that everything works without any issues.

>I found that the unsafe secrets override was still necessary in `installCheck`, since the build sandbox doesn't have a secret store available.

I think that totally makes sense.


> I also noticed your implementation takes a few different packaging approaches. Since I'm new to nixpkgs, I'm not sure whether it's better to mirror those changes here as well, or keep this update minimal if the current version looks acceptable.

Actually, I am brand new to nixpkgs (no commits), so my packaging was just a rough draft. Please don't worry about mirroring my changes. Your version looks perfect!

Reviewed-by: yunusey <yunusey@users.noreply.github.com>
