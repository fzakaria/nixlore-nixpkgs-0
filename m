From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Tue, 27 Jan 2026 10:01:34 +0000
Message-ID: <427528.c3804240038@nixpkgs.nixlore.dev>
In-Reply-To: <427528@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#issuecomment-3804240038
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed, @rnhmjoj could you revert or offer an option for opt-out? While it seems to work well enough for common use cases that it took weeks for many to notice - thank you for testing properly! - opting-out should still be made easy for a while IMO.

And unless I am mistaken, there wasn't any effort to discuss the patch to wpa_supplicant with upstream before merging?

(I also think merging such a big change yourself, seemingly without any approvals is less than ideal to be honest)
