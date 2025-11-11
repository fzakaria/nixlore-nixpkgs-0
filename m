From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostapd: enable cli line editing and history
Date: Tue, 11 Nov 2025 19:22:54 +0000
Message-ID: <460584.c3518426734@nixpkgs.nixlore.dev>
In-Reply-To: <460584@nixpkgs.nixlore.dev>
References: <460584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460584#issuecomment-3518426734
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> First time PR here, so very open to feedback if I missed anything!

Welcome! :)

> I ran the following nixpkgs-review command and have successfully used the resulting hostapd binary with a handful of basic open, WPA2, WPA3 configs.

Sounds great! While reviewing this I found the following comment in the upstream config file in hostapd:

> ```
> # Include internal line edit mode in wpa_cli. This can be used as a replacement
> # for GNU Readline to provide limited command line editing and history support.
> ```
> #CONFIG_WPA_CLI_EDIT=y

It also enables this option by default only on android platforms, which tleads me to believe that there should be a way to get the same behavior by using readline
