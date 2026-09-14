From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hostapd,wpa_supplicant: 2.11 -> 2.12
Date: Mon, 14 Sep 2026 16:37:56 +0000
Message-ID: <561106.c5667364279@nixpkgs.nixlore.dev>
In-Reply-To: <561106@nixpkgs.nixlore.dev>
References: <561106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561106#issuecomment-5667364279
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for 26.05, the config change presumably means that that is out of the question for hostapd, and fixing #537356 there will require applying the list of patches from the upstream advisory. The wpa_supplicant on the other hand should be backportable as is?
