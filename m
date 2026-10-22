From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kernel: add uas to default initrd modules
Date: Thu, 22 Oct 2026 21:18:53 +0000
Message-ID: <577490.r5620991124@nixpkgs.nixlore.dev>
In-Reply-To: <577490@nixpkgs.nixlore.dev>
References: <577490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577490#pullrequestreview-5620991124
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... The comment higher up in this code suggests that this is legacy code and shouldn't even be necessary since a long time ago if you use `nixos-generate-config`. For initrds that are meant to work on arbitrary hardware without specific configuration, we have the `hardware.enableAllHardware` option, which already includes `uas`. Is there a reason you can't use that?
