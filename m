From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quartus-prime-lite: Fix crash under Rosetta Linux
Date: Thu, 09 Jul 2026 07:43:30 +0000
Message-ID: <539724.r4660946865@nixpkgs.nixlore.dev>
In-Reply-To: <539724@nixpkgs.nixlore.dev>
References: <539724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539724#pullrequestreview-4660946865
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit hesitant about this. Nix is already a "strange environment" for many programs, and if something breaks this will be yet another source of "Nix is different".

Is it possible to add this code in a local overlay instead? If not we should definitely fix that.
