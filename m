From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yubioath-flutter : (not working) ModuleNotFoundError: No module named 'smartcard.pcsc.PCSCContext'
Date: Thu, 24 Jul 2025 01:06:55 +0000
Message-ID: <427416.c3111621780@nixpkgs.nixlore.dev>
In-Reply-To: <427416@nixpkgs.nixlore.dev>
References: <427416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427416#issuecomment-3111621780
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you enable `services.pcscd`? I had this issue and it was fixed for me on unstable.
