From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: unconditionally add .override
Date: Fri, 24 Oct 2025 21:35:31 +0000
Message-ID: <455362.r3378939835@nixpkgs.nixlore.dev>
In-Reply-To: <455362@nixpkgs.nixlore.dev>
References: <455362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455362#pullrequestreview-3378939835
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With these changes, `override` is being added to the result, not the function.

I don't think this _particularly_ changes how lazily `f` is evaluated; rather it just moves the `override` attribute to the wrong place.
