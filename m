From: "TwoUnderscorez" <TwoUnderscorez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mfcj4540dw driver
Date: Wed, 01 Apr 2026 09:54:07 +0000
Message-ID: <483119.c4168906923@nixpkgs.nixlore.dev>
In-Reply-To: <483119@nixpkgs.nixlore.dev>
References: <483119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483119#issuecomment-4168906923
X-GitHub-Login: TwoUnderscorez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt Sorry for the delay, had to find some time to make sure everything works.

When I said that it works over WLAN with IPP what I meant is that after installing this driver CUPS shows IPP Everywhere as an options in this menu, but this option doesn't exist if this driver is not installed (I wouldn't have gone through the pain of writing this package if the printer worked without it):
https://github.com/user-attachments/assets/f585d3b8-03f4-4ccb-9df3-c3f2d4f99f3c
