From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] petsc: 3.23.5 -> 3.23.6
Date: Wed, 03 Sep 2025 08:50:00 +0000
Message-ID: <439571.c3248291363@nixpkgs.nixlore.dev>
In-Reply-To: <439571@nixpkgs.nixlore.dev>
References: <439571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439571#issuecomment-3248291363
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @sheepforce have you considered maintain the fork of petsc with parmetis enabled in nixos-qchem.
Since parmetis is unfree and nixos hydra will never build pflortran. We might not be aware when pflotran is broken.
