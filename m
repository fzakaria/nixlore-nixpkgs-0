From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.progressbar33: modernize and migrate to pyproject
Date: Sat, 30 May 2026 22:06:05 +0000
Message-ID: <523002.r4396054851@nixpkgs.nixlore.dev>
In-Reply-To: <523002@nixpkgs.nixlore.dev>
References: <523002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523002#pullrequestreview-4396054851
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm it seems that the only place `progressbar33` is used is for diffoscope. I'm not sure why we aren't using the regular `progressbar` package, which has been updated.
