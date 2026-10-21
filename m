From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Use_cacert=E2=80=99s_setup_hook_instead_of_manually_setting_cer?= =?utf-8?q?tificate_variables?=
Date: Wed, 21 Oct 2026 10:55:06 +0000
Message-ID: <576784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576784
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

several packages explicitly set SSL_CERT_FILE or NIX_SSL_CERT_FILE to ${cacert}/etc/ssl/certs/ca-bundle.crt, although cacert already exports these through its setup hook

this could be a good easy issue to start contributing to nixpkgs

---
GitHub: https://github.com/NixOS/nixpkgs/issues/576784
