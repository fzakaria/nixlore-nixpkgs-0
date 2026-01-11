From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager: 10-second delay for wifi after wake
Date: Sun, 11 Jan 2026 17:23:53 +0000
Message-ID: <476906.c3735107069@nixpkgs.nixlore.dev>
In-Reply-To: <476906@nixpkgs.nixlore.dev>
References: <476906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476906#issuecomment-3735107069
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably that NetworkManager doesn't expect the daemon to be restarted externally and the retry logic isn't optimal. When using wpa_supplicant standalone, there isn't such a large delay.
