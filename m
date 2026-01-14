From: "not-my-profile" <not-my-profile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cgit: make checkExportOkFiles not nullable again
Date: Wed, 14 Jan 2026 17:06:19 +0000
Message-ID: <480081.c3750612694@nixpkgs.nixlore.dev>
In-Reply-To: <480081@nixpkgs.nixlore.dev>
References: <480081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480081#issuecomment-3750612694
X-GitHub-Login: not-my-profile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell the assertion can't work when the option isn't nullable. Without it the error message you get is:

> error: The option `services.cgit."example.com".gitHttpBackend.checkExportOkFiles' was accessed but has no value defined. Try setting the option.

Which I think is userfriendly enough.
