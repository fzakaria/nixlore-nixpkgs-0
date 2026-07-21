From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rc: fix build with "editline" library
Date: Tue, 21 Jul 2026 13:00:04 +0000
Message-ID: <543003.c5034342245@nixpkgs.nixlore.dev>
In-Reply-To: <543003@nixpkgs.nixlore.dev>
References: <543003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543003#issuecomment-5034342245
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know about automated tests, but `nix-build -A rc.tests` is a nice thing on its own. Cherry-picked. And while I am on it, also fixed static readline build (previously static rc was built w/o line editing of any kind).
