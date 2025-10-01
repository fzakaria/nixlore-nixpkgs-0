From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: temporarily remove broken py-slvs
Date: Wed, 01 Oct 2025 09:14:27 +0000
Message-ID: <447676.c3355441257@nixpkgs.nixlore.dev>
In-Reply-To: <447676@nixpkgs.nixlore.dev>
References: <447676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447676#issuecomment-3355441257
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any criteria that which pythonPackages should be included in freecad by default.

imo it should be those required by default functionality. So i would default-include things like the 3rd party components, but not include things required for plugin store
