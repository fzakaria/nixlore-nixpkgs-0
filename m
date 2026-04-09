From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: build with nvshmem support
Date: Thu, 09 Apr 2026 23:12:45 +0000
Message-ID: <508278.c4218380807@nixpkgs.nixlore.dev>
In-Reply-To: <508278@nixpkgs.nixlore.dev>
References: <508278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508278#issuecomment-4218380807
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unless there are known incompatibilities / issues seems more sensible to have this follow the cudaSupport toggle and avoid introducing a new flag that can rot. Not too familiar with the cuda platform stuff - is it unavailable for the jetson/arm sbc stuff?

Sounds fair to me. @ConnorBaker @SomeoneSerge any thoughts?
