From: "MfCrizz" <MfCrizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages.sddm: define with callPackage without kdePackages
Date: Sat, 11 Jul 2026 09:39:09 +0000
Message-ID: <539551.c4944438996@nixpkgs.nixlore.dev>
In-Reply-To: <539551@nixpkgs.nixlore.dev>
References: <539551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539551#issuecomment-4944438996
X-GitHub-Login: MfCrizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this causes an issue with localization. e.g. `de_AT` is no longer propagated from `i18n.defaultLocale`.  Since my last `nix flake update`, sddm has English as locale, had to revert to a prev generation. :thinking:
