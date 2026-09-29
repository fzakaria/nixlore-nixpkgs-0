From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport 26.05] wpa_supplicant: 2.11 -> 2.12, hostapd: apply 2026-1 patches
Date: Tue, 29 Sep 2026 14:02:02 +0000
Message-ID: <567029.c5891863456@nixpkgs.nixlore.dev>
In-Reply-To: <567029@nixpkgs.nixlore.dev>
References: <567029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567029#issuecomment-5891863456
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not directly cherry-picked since the wpa_supplicant squashes together two commits from master (package update + patch restoration) and the hostapd patches don't exist in master. Hostapd 2.12 changes the configuration format subtly, which in my eyes disqualifies that update from backporting, hence this PR applies the individual 2.11 security advisory patches instead.

In hindsight maybe this is sufficiently different from the commits in master that it should not have been marked as a backport at all...
