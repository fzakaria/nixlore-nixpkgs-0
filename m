From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hostapd,wpa_supplicant: 2.11 -> 2.12
Date: Thu, 24 Sep 2026 12:18:47 +0000
Message-ID: <561106.c5813927550@nixpkgs.nixlore.dev>
In-Reply-To: <561106@nixpkgs.nixlore.dev>
References: <561106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561106#issuecomment-5813927550
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be that way. The arch and iwd wikis recommend outright disabling 4-way handshake offloading to the broadcom firmware via a kernel command line / module parameter, but that seems a bit impractical to do here, so the patch will have to do.
