From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux-pam: incomplete fix for cve-2025-6020
Date: Sat, 01 Nov 2025 21:32:28 +0000
Message-ID: <457637.c3476864009@nixpkgs.nixlore.dev>
In-Reply-To: <457637@nixpkgs.nixlore.dev>
References: <457637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457637#issuecomment-3476864009
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bit weird: Red Hat product errata [RHSA-2025:15099](https://access.redhat.com/errata/RHSA-2025:15099) mentions this has been fixed in pam-1.5.1-26.el9_6.
Looking at https://git.rockylinux.org/staging/rpms/pam/-/commit/44aa163026f05df91429ffcae635944264e3e85f it seems the fixing commit upstream is https://github.com/linux-pam/linux-pam/commit/475bd60c552b98c7eddb3270b0b4196847c0072e but it's already the one we cherry-picked in #418180 and #421734
