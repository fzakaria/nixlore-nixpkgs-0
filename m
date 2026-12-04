From: "dkg" <dkg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg_25_experimental: init at 2.5.24
Date: Fri, 04 Dec 2026 18:33:55 +0000
Message-ID: <515601.c7420602049@nixpkgs.nixlore.dev>
In-Reply-To: <515601@nixpkgs.nixlore.dev>
References: <515601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515601#issuecomment-7420602049
X-GitHub-Login: dkg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I really need a modern GnuPG so that I can use post-quantum algorithms.

Do you need to use post-quantum algorithms to communicate with other users of OpenPGP?  or do you need to use them to communicate *only* with other users of the latest release of GnuPG?  GnuPG does not seem to be implementing [the consensus OpenPGP pqc algorithms](https://www.rfc-editor.org/info/rfc9980/) reliably, but instead has rolled its own wireformat that no one else supports.  Furthermore, its so-called "stable" branch appears to be [riddled with PQC implementation bugs](https://lists.gnupg.org/pipermail/gnupg-devel/2026-November/036535.html).

GnuPG is doing real harm to its userbase and the broader OpenPGP ecosystem here, both by claiming that a clearly untested implementation is "stable" and by inventing its own formats rather than working with the wider community to ensure interoperability.
