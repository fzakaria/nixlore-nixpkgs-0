From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: process for dropping package that is a frequently-used dependency
Date: Fri, 07 Aug 2026 08:00:46 +0000
Message-ID: <548704.c5214206589@nixpkgs.nixlore.dev>
In-Reply-To: <548704@nixpkgs.nixlore.dev>
References: <548704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548704#issuecomment-5214206589
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for curiosity: since this issue hit a lot of users, and we didn't get any deprecation warning before, why NixOS Team that has the grants to rollback the status before this breaking change is sleeping? @mweinelt tagging you because you were the one removing several of those GTK themes. Can you please rollback them and just remove the **_optional_** engine-murrine dependency? Please consider also similar GTK themes here https://github.com/NixOS/nixpkgs/issues/549887 to rollback as well.
