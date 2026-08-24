From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openterface-qt: 0.5.28 -> 0.5.31, change udev rules
Date: Mon, 24 Aug 2026 11:21:42 +0000
Message-ID: <555857.c5394493186@nixpkgs.nixlore.dev>
In-Reply-To: <555857@nixpkgs.nixlore.dev>
References: <555857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555857#issuecomment-5394493186
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bus 003 Device 018: ID 1a86:fe0c QinHeng Electronics USB Serial

This device is supported. I can add this udev rule here if necessary:
https://github.com/TechxArtisanStudio/Openterface_QT/blob/173738b4f778ee8471961e11d8f6530ad4ddbbfb/packaging/archlinux/openterfaceqt-udev.rules#L12-L15
