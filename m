From: "Fif0uxx" <Fif0uxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/calibre-web: allow enabling individual optional features
Date: Tue, 07 Apr 2026 17:02:59 +0000
Message-ID: <474850.c4200833941@nixpkgs.nixlore.dev>
In-Reply-To: <474850@nixpkgs.nixlore.dev>
References: <474850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474850#issuecomment-4200833941
X-GitHub-Login: Fif0uxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adamcstephens Thanks for the reply! Since you are okay with someone reusing your work from #474850, it would be great to finally get this integrated.

@pborzenkov, as the maintainer of this package, could you please take a look? We are now in 2026 and Kobo support is still broken by default in nixpkgs due to the missing jsonschema and pycryptodome dependencies.

Many users are still forced to use manual overridePythonAttrs hacks to keep their e-readers working. Would you be open to a PR that officially adds a toggle (e.g., services.calibre-web.features.kobo.enable) to include these optional dependencies properly?
