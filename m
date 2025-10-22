From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.limine.secureBoot: fix secure boot check
Date: Wed, 22 Oct 2025 14:34:00 +0000
Message-ID: <454563.c3432686649@nixpkgs.nixlore.dev>
In-Reply-To: <454563@nixpkgs.nixlore.dev>
References: <454563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454563#issuecomment-3432686649
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also just for future reference, or until mokutil stops working, `sbctl status` works too:

```
❯  sbctl status
Installed:	✓ sbctl is installed
Owner GUID:	bc10798e-e105-4037-a218-c7cd0a2547fd
Setup Mode:	✓ Disabled
Secure Boot:	✓ Enabled
Vendor Keys:	microsoft tpm-eventlog builtin-db builtin-db builtin-KEK
```
