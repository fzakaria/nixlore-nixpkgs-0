From: "codebam" <codebam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireshark: cannot capture usbmon interfaces
Date: Thu, 16 Apr 2026 02:29:11 +0000
Message-ID: <510465.c4257013351@nixpkgs.nixlore.dev>
In-Reply-To: <510465@nixpkgs.nixlore.dev>
References: <510465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510465#issuecomment-4257013351
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround:

```
services.udev.extraRules = ''
  SUBSYSTEM=="usbmon", GROUP="wireshark", MODE="0640"
'';
```
