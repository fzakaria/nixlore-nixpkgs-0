From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.optimum-onnx: undo dependency relaxation
Date: Sun, 22 Mar 2026 21:41:19 +0000
Message-ID: <502151.c4107039875@nixpkgs.nixlore.dev>
In-Reply-To: <502151@nixpkgs.nixlore.dev>
References: <502151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502151#issuecomment-4107039875
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So then downgrades must happen on top-level by overriding python3Packages? Or what is the purpose of keeping older versions in python3Packages?

Overrides are acceptable in applications (which are leaf packages and will not be used within a python environment). This is why `transformers_4` was later re-introduced.
