From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildBazelPackage: support __structuredAttrs = true
Date: Thu, 23 Apr 2026 21:48:33 +0000
Message-ID: <512134.c4308441485@nixpkgs.nixlore.dev>
In-Reply-To: <512134@nixpkgs.nixlore.dev>
References: <512134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512134#issuecomment-4308441485
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the double-underscore looks like it is something that be set centrally somewhere, not in leaf projects.

Although the goal is to set it by default in the future (I think), derivations can already opt-in.
