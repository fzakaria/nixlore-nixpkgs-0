From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hostapd: set ieee80211w to 2 for wpa3-sae
Date: Sat, 10 Jan 2026 03:14:23 +0000
Message-ID: <478616.c3731725554@nixpkgs.nixlore.dev>
In-Reply-To: <478616@nixpkgs.nixlore.dev>
References: <478616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478616#issuecomment-3731725554
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jcumming, as you found in https://github.com/NixOS/nixpkgs/pull/476695, setting ieee80211w=2 fixes things. This PR sets this for wpa3-sae, so this should means things work out the box. If you could test this PR, that'd be much appreciated!
