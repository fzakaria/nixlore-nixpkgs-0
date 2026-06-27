From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fixes systemd-boot assertion issue introduced by #535309
Date: Sat, 27 Jun 2026 11:18:53 +0000
Message-ID: <535825.c4817066040@nixpkgs.nixlore.dev>
In-Reply-To: <535825@nixpkgs.nixlore.dev>
References: <535825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535825#issuecomment-4817066040
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ninelore Yes yes! Sorry I wasn't clear, I only mean in the case where the user wants to have the `efiBootStub` enabled for example in order to enable `systemd-boot`

EDIT: If the user wants to have `systemd-boot`, THEN, their must have `CONFIG_EFI_STUB` explicitly in their config.
