From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenSC pkcs11-tool Key Generation pkcs11-tool.c test_kpgen_certwrite buffer overflow
Date: Tue, 02 Jun 2026 08:47:37 +0000
Message-ID: <527001.c4600506487@nixpkgs.nixlore.dev>
In-Reply-To: <527001@nixpkgs.nixlore.dev>
References: <527001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527001#issuecomment-4600506487
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are, the CVE description and metadata are wrong.  All published versions are impacted. The fix https://github.com/OpenSC/OpenSC/commit/814f745b3b6d100295f65f1935edd33d520d33ab is not present in a tagged release.
