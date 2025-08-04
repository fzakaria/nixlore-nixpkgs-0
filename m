From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yubioath-flutter : (not working) ModuleNotFoundError: No module named 'smartcard.pcsc.PCSCContext'
Date: Mon, 04 Aug 2025 09:01:39 +0000
Message-ID: <427416.c3149723756@nixpkgs.nixlore.dev>
In-Reply-To: <427416@nixpkgs.nixlore.dev>
References: <427416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427416#issuecomment-3149723756
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The UI loads after deleting `~.local/share/com.yubico.yubioath/shared_preferences.json`, but the app is still broken. The `ModuleNotFoundError: No module named 'smartcard.pcsc.PCSCContext'` error persists, and the app fails to create a smartcard connection. Pcsd is running and shows no relevant logs.

I had the exact same issue, but using the master branch I didn't have any issues with it. Can you recheck? Maybe clone out nixpkgs, and `nix-build -A yubioath-flutter` and see.
