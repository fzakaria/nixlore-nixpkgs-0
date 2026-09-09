From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust-bindgen/rustPlatform.bindgenHook: Missing target triplet (& ABI) fixes from CC wrapper
Date: Wed, 09 Sep 2026 00:46:50 +0000
Message-ID: <473862.c5594027785@nixpkgs.nixlore.dev>
In-Reply-To: <473862@nixpkgs.nixlore.dev>
References: <473862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473862#issuecomment-5594027785
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like #558886 has opened up a base for implementing this. I'll mess around with that once it reaches master.

Would it be acceptable to duplicate this target checking & adjusting code from the Clang cc-wrapper, or would it maybe be better to elevate it into a `lib.*System` attribute (`lib.*System.clangTriplet`?) that can be used in both places to avoid redundancy?
