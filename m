From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gamdl: init at 3.8.4
Date: Tue, 12 Aug 2025 07:35:22 +0000
Message-ID: <432872.r3109010921@nixpkgs.nixlore.dev>
In-Reply-To: <432872@nixpkgs.nixlore.dev>
References: <432872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432872#pullrequestreview-3109010921
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bdim404 I tried to cleanup a bit the pr for you. Unfortunately, `pymp4` tests are still failing. After some investigation, this is caused by construct dependency, being not compatible with the one expected. There is [a pr that tries to upgrade from Construct 2.8.8 to 2.10.68](https://github.com/beardypig/pymp4/pull/24), but it seems that more work it needed to make it work with python 3.13
