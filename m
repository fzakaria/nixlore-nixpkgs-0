From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] importNpmLock: fix handling of git url
Date: Mon, 10 Nov 2025 18:24:56 +0000
Message-ID: <456663.c3513292501@nixpkgs.nixlore.dev>
In-Reply-To: <456663@nixpkgs.nixlore.dev>
References: <456663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456663#issuecomment-3513292501
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the strategy for handling overrides, removing them causes `npm install` if they aren't direct dependencies. Patching overrides to point to the tgz path works in both cases.
