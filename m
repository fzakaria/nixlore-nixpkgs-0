From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/agda: Keep `passthru` in `mkDerivation`
Date: Thu, 27 Nov 2025 19:06:20 +0000
Message-ID: <465615.r3516699749@nixpkgs.nixlore.dev>
In-Reply-To: <465615@nixpkgs.nixlore.dev>
References: <465615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465615#pullrequestreview-3516699749
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bit verbose. Would it suffice to replace `args // defaults args` with a `recursiveUpdate` on line 154?
