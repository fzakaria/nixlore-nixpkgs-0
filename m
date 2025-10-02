From: "tsandrini" <tsandrini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbmd: init at 0.13-unstable-2025-08-08
Date: Thu, 02 Oct 2025 10:17:49 +0000
Message-ID: <447938.c3360332369@nixpkgs.nixlore.dev>
In-Reply-To: <447938@nixpkgs.nixlore.dev>
References: <447938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447938#issuecomment-3360332369
X-GitHub-Login: tsandrini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @qzylinra !, regarding your styleguide comments

- this PR uses the same style for go modules that is used everywhere in nixpkgs
- also formatted with nixfmt (rfc-style)
- `meta = with lib; {` is also a normal often used pattern
- `finalAttrs` isn't useful here for anything else, `let ...; in ...` is preferable then + is also common

I basically just copied already existing go derivations and already existing conventions so this should be okay, hopefully.
