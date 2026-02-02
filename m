From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stirling-pdf: 1.5.0 -> 2.4.5; stirling-pdf-desktop: init at 2.4.5
Date: Mon, 02 Feb 2026 08:58:57 +0000
Message-ID: <480680.c3833835648@nixpkgs.nixlore.dev>
In-Reply-To: <480680@nixpkgs.nixlore.dev>
References: <480680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480680#issuecomment-3833835648
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vicgeentor The relevant log is

```
stirling-pdf> * What went wrong:
stirling-pdf> Could not connect to the Gradle daemon.
stirling-pdf> Daemon uid: 32ccfde7-cdfa-4326-9df9-b49e53a9afa3 with diagnostics:
stirling-pdf> Daemon pid: 23622
stirling-pdf>   log file: /nix/build/nix-4113-2875615307/tmp.UPBA43IiE3/daemon/8.14.4/daemon-23622.out.log
```

This looks more like a systematic issue than a problem with this package specifically.
