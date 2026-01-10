From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hostapd: set ieee80211w to 2 for wpa3-sae
Date: Sat, 10 Jan 2026 11:12:29 +0000
Message-ID: <478616.r3646723001@nixpkgs.nixlore.dev>
In-Reply-To: <478616@nixpkgs.nixlore.dev>
References: <478616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478616#pullrequestreview-3646723001
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it intended that `sae_require_mfp` is 0 in all of these configurations? I don't think I have the full picture of what the spec says here, but it sounds like something that should be enabled for `wpa3-sae-transition` to force mfp for SAE capable devices.
