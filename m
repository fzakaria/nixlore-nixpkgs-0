From: "nacno-toporiame" <nacno-toporiame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: iwd with eduroam using EAP-TLS - tracking
Date: Wed, 04 Nov 2026 16:40:34 +0000
Message-ID: <583203.c6636295679@nixpkgs.nixlore.dev>
In-Reply-To: <583203@nixpkgs.nixlore.dev>
References: <583203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583203#issuecomment-6636295679
X-GitHub-Login: nacno-toporiame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 13\. could our iwd package potentially be missing userspace crypto libraries?

From what I understood, iwd seems to be written to make use of the kernel's crypto capabilities whenever applicable, cf. https://github.com/NixOS/nixpkgs/issues/564013 for another instance of this pattern. It seems that the kernel's developers would like to push for the transition into userspace crypto.
