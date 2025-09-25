From: "mmkaram" <mmkaram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yubikey-manager: Recent update breaks yubioath-flutter
Date: Thu, 25 Sep 2025 20:03:44 +0000
Message-ID: <442315.c3335756761@nixpkgs.nixlore.dev>
In-Reply-To: <442315@nixpkgs.nixlore.dev>
References: <442315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442315#issuecomment-3335756761
X-GitHub-Login: mmkaram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify, `yubikey-manager` is borked as of verion 5.8.0, and `yubioath-flutter` needs it to work properly. So the temporary fix is to just override `yubikey-manager` and leave `yubioath-flutter` alone. The eventual permanent fix is to wait for upstream to fix the issue with 5.8.0?
