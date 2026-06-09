From: "Alexey-T" <Alexey-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_cudatext:_1.202.1_=E2=86=92_1.234.4.0?=
Date: Tue, 09 Jun 2026 17:38:51 +0000
Message-ID: <508925.c4662383231@nixpkgs.nixlore.dev>
In-Reply-To: <508925@nixpkgs.nixlore.dev>
References: <508925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508925#issuecomment-4662383231
X-GitHub-Login: Alexey-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Running cudatext-gtk-x86_64-linux on my laptop with gnome and trying to 'save as' shows a pop-up saying Cudatext is not Responding' and only action is to force quit.
> 
> cudatext-x86_64-linux works fine.

did you set lazarus-widgets gtk1 or gtk2 or gtk3?
which version of lazarus?

it is important, coz if it's gtk3 and not last-Git-lazarus, it was fixed in last Git, https://gitlab.com/freepascal.org/lazarus/lazarus/-/work_items/41546
