From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to boot
Date: Tue, 01 Dec 2026 09:07:48 +0000
Message-ID: <578910.c7306258452@nixpkgs.nixlore.dev>
In-Reply-To: <578910@nixpkgs.nixlore.dev>
References: <578910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578910#issuecomment-7306258452
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't really imagine a way for a warning to make sense. It *is* possible to create a working config with lockdown enabled, we just don't have an upstream way to do that yet; so the warning would be invalid for those who do have it working. If you enable lockdown, you should expect failures when your modules aren't signed. It's kinda just *what that param does*. I don't think it makes sense to try and warn users that the option they're enabling does what it's designed to do.
