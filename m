From: "natejank" <natejank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: Broken EAP-TLS though wpa_supplicant
Date: Sun, 25 Jan 2026 01:06:33 +0000
Message-ID: <480355.c3795787090@nixpkgs.nixlore.dev>
In-Reply-To: <480355@nixpkgs.nixlore.dev>
References: <480355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480355#issuecomment-3795787090
X-GitHub-Login: natejank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After inspecting the certificates provided by my university, it appears they are signed by the university's own root certificate authority instead of a trusted CA.

Similarly, the eduroam device management profile on macos includes the installation of a root CA certificate for the university.
