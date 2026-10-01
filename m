From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport 26.05] wpa_supplicant: 2.11 -> 2.12, hostapd: apply 2026-1 patches
Date: Thu, 01 Oct 2026 19:46:11 +0000
Message-ID: <567029.c5939245971@nixpkgs.nixlore.dev>
In-Reply-To: <567029@nixpkgs.nixlore.dev>
References: <567029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567029#issuecomment-5939245971
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I mean the w1.fi patches are obvious, I'm switching them over rn. I meant that the revert-change-breaking-auth-broadcom.patch is 3rd party since it's from arch. But that is vendored in the version that went to main anyway so I guess that one is fine to leave as is.
