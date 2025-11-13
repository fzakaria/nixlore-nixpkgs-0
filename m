From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stratisd: 3.8.2 -> 3.8.6
Date: Thu, 13 Nov 2025 19:06:02 +0000
Message-ID: <460850.c3529284118@nixpkgs.nixlore.dev>
In-Reply-To: <460850@nixpkgs.nixlore.dev>
References: <460850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460850#issuecomment-3529284118
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao Yea, I guess it does. I still think it's silly that they have warnings as errors enabled outside of CI, but I've changed the PR to just update the package, and I've run the `stratis` and `installer-systemd-stage-1.stratis` NixOS tests.
