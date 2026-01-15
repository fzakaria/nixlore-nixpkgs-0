From: "davidwheeler123" <davidwheeler123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple-sdk: drop `FamilyDisplayName`
Date: Thu, 15 Jan 2026 23:06:13 +0000
Message-ID: <465669.c3757309428@nixpkgs.nixlore.dev>
In-Reply-To: <465669@nixpkgs.nixlore.dev>
References: <465669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465669#issuecomment-3757309428
X-GitHub-Login: davidwheeler123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I found that there was some conflict between the maxOS built-in git and newer nixpkgs, somehow involving oh-my-zsh. 
* disabling oh-my-zsh config made the issue go away (not a good fix)
* `unset DEVELOPER_DIR` also made it go away (also not a good fix)

The cleanest fix we came up with was `brew install git`
