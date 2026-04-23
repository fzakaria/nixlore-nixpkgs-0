From: "nicolas-guichard" <nicolas-guichard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildBazelPackage: support __structuredAttrs = true
Date: Thu, 23 Apr 2026 08:54:17 +0000
Message-ID: <512134.c4303058551@nixpkgs.nixlore.dev>
In-Reply-To: <512134@nixpkgs.nixlore.dev>
References: <512134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512134#issuecomment-4303058551
X-GitHub-Login: nicolas-guichard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes livegrep builds alright with this. I've now converted bant as well.

There's an issue where the fixed-output derivation's output somehow refers to itself when built with `__structuedAttrs`, same as 283bca9648fc1afb01d3e4c3b5919251429da907. I initially set allowedRequisites in livegrep but it probably makes sense to move it to buildBazelPackage?
