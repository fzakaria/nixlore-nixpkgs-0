From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/cygwin: add cross bootstrap tools
Date: Tue, 24 Feb 2026 12:43:58 +0000
Message-ID: <475998.c3951519038@nixpkgs.nixlore.dev>
In-Reply-To: <475998@nixpkgs.nixlore.dev>
References: <475998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475998#issuecomment-3951519038
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we just cross compile from a pure bootstrap platform and say, well, you need multiple types of builders if it isn't cached?

I did have a stdenv based on stdenv/cross before this one.  It would be very frustrating for an end user IMO.

This is quite similar to what freebsd and darwin do.  This change doesn't even have the stdenv yet.  I really just want all the things required by stdenv to be in hydra, so we can keep them building while we do the rest of the work.

I think long-term, minimal-bootstrap would be a great way to go, but it's very linux-centric at the moment.
