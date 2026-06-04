From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kmscon: systemd and dbus not present in session after login
Date: Thu, 04 Jun 2026 20:23:37 +0000
Message-ID: <528069.c4625805495@nixpkgs.nixlore.dev>
In-Reply-To: <528069@nixpkgs.nixlore.dev>
References: <528069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528069#issuecomment-4625805495
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be another side effect of kmscon switching to libseat. Disabling libseat avoids this problem, but I haven't found any other workarounds.
