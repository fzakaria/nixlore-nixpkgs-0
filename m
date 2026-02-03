From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] modemmanager: update to 1.24.2
Date: Tue, 03 Feb 2026 21:47:45 +0000
Message-ID: <470554.c3843850751@nixpkgs.nixlore.dev>
In-Reply-To: <470554@nixpkgs.nixlore.dev>
References: <470554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470554#issuecomment-3843850751
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

modemmanager is used in many things and triggers 5000+ rebuilds, so this must target staging and running nixpkgs-review for anything more than maybe your system or modemmanager or networkmanager is most likely not going to work.

Also the PR and commit title must be "modemmanager: 1.24.0 -> 1.24.2"
