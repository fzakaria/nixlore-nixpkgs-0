From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: fix CMake 4.0 builds
Date: Fri, 17 Oct 2025 18:36:11 +0000
Message-ID: <451118.c3416668025@nixpkgs.nixlore.dev>
In-Reply-To: <451118@nixpkgs.nixlore.dev>
References: <451118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451118#issuecomment-3416668025
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's some assertions in `TestOpenSSLMemoryLeaks.test_x25519_pubkey_from_private_key` and `TestOpenSSLMemoryLeaks.test_write_pkcs12_key_and_certificates`.
[280i1ryj9gl098cnkrq8h75gky5jyrf1-python3.11-cryptography-40.0.1.log](https://github.com/user-attachments/files/22977902/280i1ryj9gl098cnkrq8h75gky5jyrf1-python3.11-cryptography-40.0.1.log)
