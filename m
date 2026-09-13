From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pipewire: microphone mute LED remains stuck on due to missing ALSA initialization
Date: Sun, 13 Sep 2026 07:51:33 +0000
Message-ID: <562661.c5652053914@nixpkgs.nixlore.dev>
In-Reply-To: <562661@nixpkgs.nixlore.dev>
References: <562661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562661#issuecomment-5652053914
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It currently executes alsactl restore -gU, which disables UCM and prevents the LED from being initialized. Was passing -U intentional there?

Yes, see https://github.com/alsa-project/alsa-utils/issues/175
