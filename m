From: "bloominstrong" <bloominstrong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn: 2.6.14 -> 2.6.19
Date: Thu, 12 Feb 2026 12:42:13 +0000
Message-ID: <489016.c3890733085@nixpkgs.nixlore.dev>
In-Reply-To: <489016@nixpkgs.nixlore.dev>
References: <489016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489016#issuecomment-3890733085
X-GitHub-Login: bloominstrong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mullvad is not  building due to it using an older version that still requires the dco patch but openvpn support has been removed in the 2025.14  see:
https://github.com/mullvad/mullvadvpn-app/blob/main/CHANGELOG.md#removed
https://mullvad.net/en/blog/removing-openvpn-15th-january-2026

@cole-h thoughts on removing the openvpn parts from mullvad?
