From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/security/acme: use environmentFile for ACME external account binding (EAB)
Date: Tue, 03 Nov 2026 01:28:30 +0000
Message-ID: <580130.c6592989995@nixpkgs.nixlore.dev>
In-Reply-To: <580130@nixpkgs.nixlore.dev>
References: <580130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580130#issuecomment-6592989995
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My desired workflow would be not to put the EAB credentials in agenix at all. The idea was to manually put the credentials in a file somewhere (like the `/run/acme_eab.env` I mentioned before), do the deploy which adds the certificates, and then delete the file once the certificates are issued.

For some providers, the EAB credentials are short-lived anyway, but the provider I'm using happens to use long-lived EAB credentials.
