From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Test failure: opensshTest
Date: Tue, 21 Oct 2025 05:36:23 +0000
Message-ID: <453782.c3424760552@nixpkgs.nixlore.dev>
In-Reply-To: <453782@nixpkgs.nixlore.dev>
References: <453782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453782#issuecomment-3424760552
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://salsa.debian.org/ssh-team/openssh/-/jobs/8462136/raw

Debian skips them FWIW...
```
09:49:09.299679201 E: run test agent-pkcs11-restrict.sh ...
09:49:09.532517695 O: SKIPPED: No PKCS#11 library found
09:49:09.535320134 E: run test agent-pkcs11-cert.sh ...
09:49:09.768385281 O: SKIPPED: No PKCS#11 library found
```
Edit: Ran them on Debian Sid with softhsm2 installed... fails for a slightly different reason:

https://github.com/user-attachments/assets/15f27455-82b1-4d07-8b51-c629d6657ff8
