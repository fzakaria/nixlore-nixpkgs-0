From: "SkamDart" <SkamDart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] faiss: optional builds for C API and shared libraries
Date: Wed, 17 Dec 2025 06:57:12 +0000
Message-ID: <466688.c3663939279@nixpkgs.nixlore.dev>
In-Reply-To: <466688@nixpkgs.nixlore.dev>
References: <466688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466688#issuecomment-3663939279
X-GitHub-Login: SkamDart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All of the python312 package failures, namely, python312Packages.pyannote-audio and python312Packages.whisper, are failing with the same error.

```bash
       error: Package ‘python3.12-speechbrain-1.0.3’ in /nix/store/fbjj81v4wkddn8l178lhmlgrdmiyxamc-source/pkgs/development/python-modules/speechbrain/default.nix:65 is not available on the requested hostPlatform:
```

This makes me feel like I'm holding nixpkgs-review wrong for Darwin.
