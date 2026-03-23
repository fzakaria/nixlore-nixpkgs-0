From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.buildOctavePackage: move OCTAVE_HISTFILE into env
Date: Mon, 23 Mar 2026 12:57:06 +0000
Message-ID: <502541.c4110418402@nixpkgs.nixlore.dev>
In-Reply-To: <502541@nixpkgs.nixlore.dev>
References: <502541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502541#issuecomment-4110418402
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We get one rebuild because `image` already had `__structuredAttrs = true;` - which probably also meant this is maybe a fix for something since `OCTAVE_HISTFILE` would no longer have been passed correctly?
